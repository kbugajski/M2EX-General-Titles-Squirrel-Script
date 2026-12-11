# UI.PanelFlag

*Squirrel (house API) · namespace*

Container config flags for UI.panel(w, h, x, y, flags).

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `absoluteChildren` | `int` | constant | Children keep the x,y they were given instead of being flowed. |
| `alwaysScrollBarX` | `int` | constant | As alwaysScrollBarY, for the horizontal bar. |
| `alwaysScrollBarY` | `int` | constant | Reserve and draw the vertical bar even when the content fits, so the body width never jumps. |
| `autoResizeX` | `int` | constant | Width tracks the body content each frame instead of clipping or scrolling it. |
| `autoResizeY` | `int` | constant | Height tracks the body content; with autoResizeX it is ImGui's AlwaysAutoResize. |
| `borderless` | `int` | constant | No border. |
| `hideScrollBars` | `int` | constant | Bars are not drawn and reserve no space. |
| `noScrollBodyY` | `int` | constant | Turn OFF the default vertical body scrolling: content taller than the panel is clipped and unreachable again. |
| `noWheelScroll` | `int` | constant | The body does not consume the wheel; it falls through to whatever is beneath. |
| `scrollBodyX` | `int` | constant | Scroll the body horizontally too, for content wider than the panel (most widgets fill the width, so this is off by default). |
| `stackHorizontal` | `int` | constant | Stack children left-to-right. |
| `stackVertical` | `int` | constant | Stack children top-to-bottom. |
| `transparent` | `int` | constant | No background fill - a bare group. |
| `unclipped` | `int` | constant | Don't clip children to the panel. |

