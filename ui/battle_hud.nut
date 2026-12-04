// The battle HUD. Positions come from ui/art.nut, which differs per game; this file doesn't.

let { px, bandLeft, image, text, button, Picture, flex, Behaviors, Watched, hud } = require("ui.lib")
let { PI, sin, cos, clamp, max } = require("math")
let { rackView, syncRack } = require("ui.rack")
let { battle } = require("ui.art")
let battleApi = require("game.battle")
let { cardManager } = require("game.ui")
let { sh } = require("daRg")

let current = @() battleApi.current()

// The rings of the wheel clockwise from the top. These are the real native buttons, placed over the
// art: icon, toggle state, greying out, hotkey and tooltip are all theirs.
const WHEEL = ["halt", "run", "guard", "fireAtWill", "skirmish", "formation", "ability", "withdraw"]
// The right-hand column, top to bottom, as native has it. A spectator gets the army switcher there instead.
const GROUPS = ["formations", "group", "aiLink"]
const SPECTATOR = ["prevArmy", null, "nextArmy"]

function placeNative(a, rightOrigin) {
  let w = a.wheel
  WHEEL.each(function(name, i) {
    let angle = i * PI / 4.0
    let cx = w.x + w.radius * sin(angle)
    let cy = w.y - w.radius * cos(angle)
    let size = w.ringSize * (w?.iconScale ?? a.iconScale)
    hud.placeButton(name, (rightOrigin[0] + px(cx - size / 2)).tointeger(), (rightOrigin[1] + px(cy - size / 2)).tointeger(),
      px(size).tointeger(), px(size).tointeger())
  })
  let size = a.groups.size * (a.groups?.iconScale ?? a.iconScale)
  foreach (column in [GROUPS, SPECTATOR])
    column.each(function(name, i) {
      if (name != null)
        hud.placeButton(name, (rightOrigin[0] + px(a.groups.x - size / 2)).tointeger(),
          (rightOrigin[1] + px(a.groups.ys[i] - size / 2)).tointeger(), px(size).tointeger(), px(size).tointeger())
    })
}

// The discs the native icons sit on, and the middle: the faction crest's job, flashing your unit markers.
function wheel(a) {
  let w = a.wheel
  let items = WHEEL.map(function(_name, i) {
    let angle = i * PI / 4.0
    let d = w.ringSize
    return image(a.radialArt, w.x + w.radius * sin(angle) - d / 2, w.y - w.radius * cos(angle) - d / 2, d, d, { color = a.radialTint })
  })
  items.append(button({
    x = w.x - w.centreSize / 2, y = w.y - w.centreSize / 2, w = w.centreSize, h = w.centreSize
    art = a.centreArt, color = a.radialTint, hoverColor = a.radialHover
    tip = "Show your units", onClick = @() current()?.flashUnitMarkers()
  }))
  if (a?.hoopArt != null) {
    let d = w.hoopSize
    items.append(image(a.hoopArt, w.x - d / 2, w.y - d / 2, d, d))
  }
  return items
}
// Power bar: our share of the men still on the field, in whole percent so it rarely rebuilds.
let powerShare = Watched(50)

function syncPower() {
  let b = current()
  if (b == null)
    return
  let s = battleApi.sideStrength(b.localSide?.index ?? 0)
  let total = s.remaining + s.enemyRemaining
  powerShare.set(total > 0 ? 100 * s.remaining / total : 50)
}

// Where the bar art is flat (art.powerRelief), lit from above so it reads as a rounded bar: a highlight over its
// top, a shade over its bottom and a darker lower edge, across the whole slot so both sides keep the same relief.
let powerBar = @(a) {
  pos = [px(a.power.x), px(a.power.y)]
  size = [px(a.power.w), px(a.power.h)]
  children = [
    @() {
      watch = powerShare
      size = [px(a.power.w * powerShare.get() / 100), flex()]
      rendObj = ROBJ_IMAGE
      image = Picture(a.powerArt)
    }
  ].extend(!(a?.powerRelief ?? false) ? [] : [
    { rendObj = ROBJ_SOLID, color = 0x50FFFFFF, size = [flex(), px(a.power.h * 0.18)], pos = [0, px(a.power.h * 0.12)] }
    { rendObj = ROBJ_SOLID, color = 0x28FFFFFF, size = [flex(), px(a.power.h * 0.22)], pos = [0, px(a.power.h * 0.30)] }
    { rendObj = ROBJ_SOLID, color = 0x30000000, size = [flex(), px(a.power.h * 0.30)], vplace = ALIGN_BOTTOM }
    { rendObj = ROBJ_SOLID, color = 0x60000000, size = [flex(), px(max(1, a.power.h * 0.1))], vplace = ALIGN_BOTTOM }
    { rendObj = ROBJ_FRAME, color = 0x80000000, borderWidth = px(1), size = flex() }
  ])
}

let clock = @(a) text("", {
  pos = [px(a.clock.x), px(a.clock.y)]
  size = [px(a.clock.w), px(a.clock.h)]
  halign = ALIGN_CENTER
  valign = ALIGN_CENTER
  fontSize = px(13)
  behavior = Behaviors.RtPropUpdate
  update = function() {
    let t = current()?.timeRemaining ?? -1
    return { text = t < 0 ? "" : $"{t / 60}:{(t % 60) < 10 ? "0" : ""}{t % 60}" }
  }
})

function setSpeed(factor) {
  let b = current()
  if (b != null)
    b.localSpeed = clamp((b.localSpeed > 0 ? b.localSpeed : 1.0) * factor, 0.5, 8.0)
}

function togglePause() {
  let b = current()
  if (b != null)
    b.paused = !b.paused
}

let paused = Watched(false)

let pauseButton = @(a) @() {
  watch = paused
  pos = [px(a.pause.x), px(a.pause.y)]
  size = [px(a.pause.w), px(a.pause.h)]
  behavior = Behaviors.Button
  onClick = @(_evt) togglePause()
  onHover = @(on) hud.tooltip(on ? "Pause" : "")
  rendObj = ROBJ_IMAGE
  image = Picture(paused.get() ? a.playArt : a.pauseArt)
}

function sync() {
  syncRack()
  syncPower()
  paused.set(current()?.paused ?? false)
}

function view() {
  let a = battle
  // The column's discs; the native buttons sit on them (placeNative).
  let groupButtons = [0, 1, 2].map(@(i) image(a.groupArt, a.groups.x - a.groups.size / 2, a.groups.ys[i] - a.groups.size / 2, a.groups.size, a.groups.size, { color = a.radialTint }))

  return {
    size = [px(1920), sh(100)]
    pos = [bandLeft, 0]
    onAttach = function() {
      hud.setRadarRect(bandLeft + px(a.radar.x).tointeger(), (sh(100) - px(a.left.h) + px(a.radar.y)).tointeger(),
        px(a.radar.w).tointeger(), px(a.radar.h).tointeger())
      placeNative(a, [bandLeft + px(1600), sh(100) - px(a.right.h)])
    }
    children = [
      // the middle band, with the rack
      {
        size = [px(1280), px(a.middle.h)]
        hplace = ALIGN_CENTER
        vplace = ALIGN_BOTTOM
        stopMouse = true
        children = [
          image(a.middleArt, 0, 0, 1280, a.middle.h)
          image(a.rackArt, 0, a.middle.h - a.rack.h, 1280, a.rack.h)
          rackView(0, a.middle.h - a.rack.h, a.rack?.cardW ?? 64, 107, a?.cardArt, 20, false, a.rack?.portraitBelowStrip ?? false)
        ]
      }
      // left: radar, clock and time controls
      {
        size = [px(320), px(a.left.h)]
        vplace = ALIGN_BOTTOM
        stopMouse = true
        children = [
          image(a.leftArt, 0, 0, 320, a.left.h)
          powerBar(a)
          pauseButton(a)
          image(a.clockArt, a.clock.x, a.clock.y, a.clock.w, a.clock.h)
          clock(a)
          button({ x = a.slow.x, y = a.slow.y, w = a.slow.w, h = a.slow.h, art = a.slowArt, tip = "Slower", onClick = @() setSpeed(0.5) })
          button({ x = a.fast.x, y = a.fast.y, w = a.fast.w, h = a.fast.h, art = a.fastArt, tip = "Faster", onClick = @() setSpeed(2.0) })
          button({ x = a.zoomOut.x, y = a.zoomOut.y, w = a.zoomOut.w, h = a.zoomOut.w, art = a.zoomOutArt, tip = "Zoom the radar out", onClick = @() hud.zoomRadar(false) })
          button({ x = a.zoomIn.x, y = a.zoomIn.y, w = a.zoomIn.w, h = a.zoomIn.w, art = a.zoomInArt, tip = "Zoom the radar in", onClick = @() hud.zoomRadar(true) })
        ]
      }
      // right: the order wheel and the group buttons
      {
        size = [px(320), px(a.right.h)]
        hplace = ALIGN_RIGHT
        vplace = ALIGN_BOTTOM
        stopMouse = true
        children = [image(a.rightArt, 0, 0, 320, a.right.h)].extend(wheel(a)).extend(groupButtons)
      }
      a.overflowArt == null ? null : image(a.overflowArt[0], -a.overflow.w, 0, a.overflow.w, a.overflow.h, { vplace = ALIGN_BOTTOM })
      a.overflowArt == null ? null : image(a.overflowArt[1], 0, 0, a.overflow.w, a.overflow.h, { vplace = ALIGN_BOTTOM, hplace = ALIGN_RIGHT, pos = [px(a.overflow.w), 0] })
    ]
  }
}

return { view, sync }
