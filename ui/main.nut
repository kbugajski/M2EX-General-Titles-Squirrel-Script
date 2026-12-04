// The HD UI's entry point. The module's return value is the layer UNDER the native UI, so native scrolls
// and panels draw on top of the HUD. gui_scene.setOverlayRoot(component) would set the layer over it.
//
// In an HD army mode this script replaces the native battle and campaign HUDs. Anything it does not
// replace stays native, and if it fails to load, the native HUD comes back.

let { sw, sh } = require("daRg")
let { Behaviors, Watched, hud } = require("ui.lib")
let battleHud = require("ui.battle_hud")
let campaignHud = require("ui.campaign_hud")

hud.replaces("battleHud")
hud.replaces("campaignHud")

let screen = Watched("none")

// Runs once per frame. Rebuilds happen only when the diff finds a change.
function sync() {
  let now = hud.screen()
  if (now != screen.get())
    screen.set(now)
  if (now == "battle")
    battleHud.sync()
  else if (now == "campaign")
    campaignHud.sync()
  return {}
}

let frameSync = {
  behavior = Behaviors.RtPropUpdate
  update = sync
}

return @() {
  watch = screen
  size = [sw(100), sh(100)]
  children = [
    frameSync
    screen.get() == "battle" ? battleHud.view()
      : screen.get() == "campaign" ? campaignHud.view()
      : null
  ]
}
