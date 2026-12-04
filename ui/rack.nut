// The unit-card rack, both screens. The native card manager stays the model: it owns the cards, the
// order and the selection, and this draws them. Per-frame values are read off the unit by RtPropUpdate;
// the list itself only rebuilds when the diff in `syncRack` finds a change.

let { px, text, Picture, flex, Behaviors, Watched, hud } = require("ui.lib")
let { min, max } = require("math")
let { cardManager } = require("game.ui")

let rack = Watched([])

// What the native card shows (cardManager.unitCardFace), as one string: a card rebuilds when it changes.
function faceKey(face) {
  if (face == null)
    return ""
  local key = $"{face.numberShown}{face.numberOutlined}{face.xpCount}{face.tint}"
  foreach (name in ["general", "armour", "weapon", "xp", "crusade", "numberUnknown", "typeUnknown"]) {
    let picture = face[name]?.picture ?? "-"
    key = $"{key}|{picture}"
  }
  return key
}

// The unit's id, its portrait (which changes with the armour tier) and the native card's face.
function syncRack() {
  let cards = cardManager()
  let count = cards.rackCount // the HUD's own rack; the card pool also holds other displays' cards
  let current = rack.get()
  local changed = false
  let next = []
  for (local i = 0; i < count; ++i) {
    let unit = cards.rackUnit(i)
    if (unit == null)
      continue
    let face = cards.rackFace(i)
    // `pool` is the card's place in the HUD's rack, which the live reads below use: a skipped slot makes it
    // differ from the place in this list, and reading by the list place showed a neighbour's number and ammo.
    let entry = { unit, id = unit.id, pool = i, portrait = unit.cardPath, face, faceKey = faceKey(face) }
    let at = next.len()
    if (!changed && (at >= current.len() || current[at].id != entry.id || current[at].pool != entry.pool
        || current[at].portrait != entry.portrait || current[at].faceKey != entry.faceKey))
      changed = true
    next.append(entry)
  }
  if (changed || next.len() != current.len())
    rack.set(next)
}

let SelectMode = @() ::Enum.SelectMode

local lastClicked = -1

function clickCard(index, unit, evt) {
  let modes = SelectMode()
  if (evt?.shiftKey && lastClicked >= 0) {
    let cards = rack.get()
    for (local i = min(lastClicked, index); i <= max(lastClicked, index) && i < cards.len(); ++i)
      cards[i].unit.select(modes.add)
    return
  }
  unit.select(evt?.ctrlKey ? modes.toggle : modes.replace)
  lastClicked = index
}

// The native card's overlay positions (ui/card_offset_defines.h), in its own pixels. On the campaign map
// the upgrades and chevrons sit `nudge` higher, and the number is at the top; in battle it is lower.
const NUMBER_X = 2
const GENERAL_X = 1
const GENERAL_Y = 11
const ARMOUR_X = 2
const ARMOUR_Y = 53
const WEAPON_X = 1
const WEAPON_Y = 42
const XP_X = 2
const XP_Y = 24
const XP_STEP = 5
const CRUSADE_X = 32
const CRUSADE_Y = 0

// Battle: one column down the left so nothing overlaps - the number on top, then the general's star, then the
// chevrons; the weapon and armour upgrades sit at the bottom left. In the card's own units.
const BATTLE_NUMBER_H = 12
const BATTLE_MARGIN = 2
const STAR_SLOT_H = 12 // kept free without a star, so chevrons line up across cards

function battleColumn(face, sprite) {
  local y = BATTLE_NUMBER_H
  let out = []
  if (face.general != null)
    out.append(sprite(face.general, GENERAL_X, y))
  y += STAR_SLOT_H
  for (local i = 0; i < face.xpCount; ++i)
    out.append(sprite(face.xp, XP_X, y + i * XP_STEP))
  local bottom = face.height - BATTLE_MARGIN
  if (face.armour != null) {
    bottom -= face.armour.height
    out.append(sprite(face.armour, ARMOUR_X, bottom))
  }
  if (face.weapon != null) {
    bottom -= face.weapon.height
    out.append(sprite(face.weapon, WEAPON_X, bottom))
  }
  out.append(sprite(face?.crusade, CRUSADE_X, CRUSADE_Y))
  return out
}

// The face's overlays, scaled from the native card onto this one (cardW x cardH, 1080p pixels).
function overlays(face, cardW, cardH, campaign) {
  if (face == null || face.width <= 0 || face.height <= 0)
    return []
  let sx = cardW.tofloat() / face.width
  let sy = cardH.tofloat() / face.height
  let nudge = campaign ? 8 : 0
  let sprite = @(s, x, y) s == null ? null : {
    rendObj = ROBJ_IMAGE
    image = Picture(s.picture)
    pos = [px(x * sx), px(y * sy)]
    size = [px(s.width * sx), px(s.height * sy)]
  }
  if (face.typeUnknown != null) {
    let s = face.typeUnknown
    return [sprite({ picture = s.picture, width = face.width / 2, height = face.height / 2 }, face.width / 4, face.height / 4)]
  }
  if (face.numberUnknown != null)
    return [sprite(face.numberUnknown, 0, 0)]
  if (!campaign)
    return battleColumn(face, sprite)
  let out = [
    sprite(face.general, GENERAL_X, GENERAL_Y)
    sprite(face.armour, ARMOUR_X, ARMOUR_Y - nudge)
    sprite(face.weapon, WEAPON_X, WEAPON_Y - nudge)
    sprite(face?.crusade, CRUSADE_X, CRUSADE_Y - nudge)
  ]
  for (local i = 0; i < face.xpCount; ++i)
    out.append(sprite(face.xp, XP_X, XP_Y - nudge + i * XP_STEP))
  return out
}

// Battle only, and they change every frame: the unit's state (they take turns; a reload greys the icon and
// fills it back from the bottom), walking or running, and the ammo bar. Read off the card live, never rebuilt.
const MOVEMENT_X = 18
const MOVEMENT_Y = 1
const AMMO_X = 14
const AMMO_Y = 71
const AMMO_W = 31
const AMMO_H = 4

let pictures = {}
function pictureOf(name) {
  if (!(name in pictures))
    pictures[name] <- Picture(name)
  return pictures[name]
}

function liveOverlays(index, face, cardW, cardH) {
  let sx = cardW.tofloat() / face.width
  let sy = cardH.tofloat() / face.height
  // Read once a frame by the first element below, which updates before the others.
  local live = null
  let hidden = { opacity = 0.0 }
  let sprite = function(s, x, y, extra = {}) {
    if (s == null)
      return hidden
    return {
      opacity = 1.0
      image = pictureOf(s.picture)
      pos = [px(x * sx), px(y * sy)]
      size = [px(s.width * sx), px(s.height * sy)]
    }.__update(extra)
  }
  let reloading = @() live?.state != null && live.stateFill >= 0
  return [
    // the state icon, greyed while reloading
    {
      rendObj = ROBJ_IMAGE
      opacity = 0.0
      behavior = Behaviors.RtPropUpdate
      update = function() {
        live = cardManager().rackFace(index)
        return sprite(live?.state, 0, 0, { color = reloading() ? 0xFF5A5A5A : 0xFFFFFFFF })
      }
    }
    // ...and the reload's progress, the icon in colour rising from the bottom
    {
      clipChildren = true
      behavior = Behaviors.RtPropUpdate
      update = function() {
        if (!reloading())
          return { size = [0, 0] }
        let s = live.state
        let h = s.height * min(1.0, live.stateFill)
        return { pos = [0, px((s.height - h) * sy)], size = [px(s.width * sx), px(h * sy)] }
      }
      children = {
        rendObj = ROBJ_IMAGE
        opacity = 0.0
        vplace = ALIGN_BOTTOM
        behavior = Behaviors.RtPropUpdate
        update = @() reloading() ? sprite(live.state, 0, 0, { pos = [0, 0] }) : hidden
      }
    }
    {
      rendObj = ROBJ_IMAGE
      opacity = 0.0
      behavior = Behaviors.RtPropUpdate
      update = @() sprite(live?.movement, MOVEMENT_X, MOVEMENT_Y)
    }
    {
      rendObj = ROBJ_SOLID
      color = 0xFFAEA69B
      pos = [px(AMMO_X * sx), px(AMMO_Y * sy)]
      size = [px(AMMO_W * sx), px(AMMO_H * sy)]
      opacity = 0.0
      behavior = Behaviors.RtPropUpdate
      update = @() { opacity = (live?.ammo ?? -1) >= 0 ? 1.0 : 0.0 }
      children = {
        rendObj = ROBJ_SOLID
        pos = [px(sx), px(sy)]
        size = [0, px(2 * sy)]
        behavior = Behaviors.RtPropUpdate
        update = @() {
          size = [px((AMMO_W - 2) * sx * max(0, live?.ammo ?? 0) / 100.0), px(2 * sy)]
          color = live?.ammoSecondary ? 0xFF32C800 : 0xFF0032C8
        }
      }
    }
  ]
}

// cardW/cardH in 1080p pixels; `backing` is the empty-slot art. `campaign` picks the native card's
// campaign layout over its battle one. `belowStrip` puts the portrait where the native battle card has it:
// full width, under the 15px strip its state icons use.
const STRIP_H = 15
const PORTRAIT_ASPECT = 0.75 // unit card portraits are 3:4

function card(entry, index, cardW, cardH, backing, campaign, belowStrip) {
  let unit = entry.unit
  let face = entry.face
  let sy = face != null && face.height > 0 ? cardH.tofloat() / face.height : 1.0
  // Read by the frame below every frame, so a hover must not rebuild the card.
  local hoverState = 0
  return {
    size = [px(cardW), px(cardH)]
    // Drag a card onto another to move the selection beside it, as the native drag: insert, before or after by
    // which half it lands on. Dragging an unselected card selects it first, as native does.
    behavior = Behaviors.DragAndDrop
    dropData = { unit }
    onDragMode = function(on, _data) {
      if (on && !unit.isSelected)
        unit.select(SelectMode().replace)
    }
    onDrop = function(data, evt) {
      if (data?.unit == null || data.unit.id == unit.id)
        return
      let r = evt?.targetRect
      cardManager().moveSelectionToUnit(unit, r == null || evt.screenX < (r.l + r.r) / 2)
    }
    key = entry.id
    onElemState = function(sf) { hoverState = sf }
    // A right click opens the unit details, as on the native card.
    onClick = @(evt) (evt?.button ?? 0) == 1 ? cardManager().rackInfo(entry.pool) : clickCard(index, unit, evt)
    onDoubleClick = @(_evt) unit.selectSameType()
    onHover = @(on) hud.tooltip(on ? cardManager().rackTooltip(entry.pool) : "") // the native card's own
    children = [
      backing == null ? null : {
        rendObj = ROBJ_IMAGE
        image = Picture(backing)
        size = flex()
        color = (face?.tint ?? 0) != 0 ? face.tint : 0xFFFFFFFF
      }
      face?.typeUnknown != null ? null : belowStrip ? {
        rendObj = ROBJ_IMAGE
        image = Picture(entry.portrait)
        pos = [0, px(STRIP_H * sy)]
        size = [px(cardW), px(min(cardW / PORTRAIT_ASPECT, cardH - STRIP_H * sy))]
        keepAspect = KEEP_ASPECT_FIT
      } : {
        rendObj = ROBJ_IMAGE
        image = Picture(entry.portrait)
        size = flex()
        margin = px(3)
        keepAspect = KEEP_ASPECT_FIT
      }
      // Selection and hover: there are no sprites for these, by design.
      {
        rendObj = ROBJ_FRAME
        size = flex()
        borderWidth = px(2)
        color = 0
        behavior = Behaviors.RtPropUpdate
        update = @() { color = unit.isSelected ? 0xFFE8C860 : (hoverState & S_HOVER) ? 0xA0FFFFFF : 0 }
      }
    ].extend(overlays(face, cardW, cardH, campaign))
     .extend(!campaign && (face?.battle ?? false) && face.width > 0 && face.height > 0 ? liveOverlays(entry.pool, face, cardW, cardH) : [])
     .append(
      // The native card's own number, read live: its men (a merged battalion's total), red while taking losses in
      // battle and blinking while taking them fast. Always present, so a card whose face changes keeps its number.
      text("", {
        pos = [px(NUMBER_X * cardW.tofloat() / max(1, face?.width ?? 1)), 0] // topmost, in both layouts
        fontSize = px(12 * sy)
        color = 0xFF000000
        fontFx = (face?.numberOutlined ?? false) ? FFT_GLOW : FFT_NONE
        fontFxColor = 0xFFCBC0BD
        behavior = Behaviors.RtPropUpdate
        update = function() {
          let f = cardManager().rackFace(entry.pool)
          if (!(f?.numberShown ?? false))
            return { text = "" }
          let n = f?.number
          return { text = n == null ? "" : $"{n}", color = f?.numberColour ?? 0xFF000000, opacity = (f?.numberBlinkOn ?? true) ? 1.0 : 0.0 }
        }
      })
    )
  }
}

// perRow slots wide, wrapping onto a second row.
function rackView(x, y, cardW, cardH, backing, perRow, campaign = false, belowStrip = false) {
  return @() {
    watch = rack
    pos = [px(x), px(y)]
    flow = FLOW_VERTICAL
    children = [0, 1].map(function(row) {
      let first = row * perRow
      let cards = rack.get()
      return {
        flow = FLOW_HORIZONTAL
        children = cards.slice(min(first, cards.len()), min(first + perRow, cards.len()))
          .map(@(entry, i) card(entry, first + i, cardW, cardH, backing, campaign, belowStrip))
      }
    })
  }
}

return { rack, syncRack, rackView }
