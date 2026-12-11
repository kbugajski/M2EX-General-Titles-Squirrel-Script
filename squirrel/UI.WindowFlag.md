# UI.WindowFlag

*Squirrel (house API) · namespace*

Window config flags for UI.window(title, w, h, x, y, flags).

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `absoluteChildren` | `int` | constant | Children keep the x,y they were given instead of being flowed. |
| `alwaysScrollBarX` | `int` | constant | As alwaysScrollBarY, for the horizontal bar. |
| `alwaysScrollBarY` | `int` | constant | Reserve and draw the vertical bar even when the content fits, so the body width never jumps. |
| `autoResizeX` | `int` | constant | Width tracks the body content each frame instead of clipping or scrolling it. |
| `autoResizeY` | `int` | constant | Height tracks the body content; with autoResizeX it is ImGui's AlwaysAutoResize. |
| `closable` | `int` | constant | Show a close (X) box: clicking it fires onClose and then DESTROYS the window. |
| `collapsed` | `int` | constant | Start rolled up to the title bar. |
| `fixedSize` | `int` | constant | Can't be resized. |
| `hidable` | `int` | constant | Show a hide (-) box left of the close box: clicking it fires onHide and hides the window, keeping the handle alive. |
| `hideScrollBars` | `int` | constant | Bars are not drawn and reserve no space. |
| `hideTitleBar` | `int` | constant | Borderless: no title bar, drag handle or close box. |
| `menuBar` | `int` | constant | Reserve a bar strip inside the window chrome, under the title bar and above the scrolling body. |
| `noAutoRaise` | `int` | constant | Clicking the window does not pull it to the front of the z-order; UI.raise and UI.lower still do. |
| `noCollapse` | `int` | constant | Double-clicking the title bar no longer rolls the window up. |
| `noScreenSnap` | `int` | constant | Don't dock to the screen edges. |
| `noScrollBodyY` | `int` | constant | Turn OFF the default vertical body scrolling: content taller than the window is clipped and unreachable again. |
| `noShadow` | `int` | constant | No drop shadow. |
| `noWheelScroll` | `int` | constant | The body does not consume the wheel; it falls through to whatever is beneath. |
| `notDraggable` | `int` | constant | Can't be dragged by the title bar. |
| `resizableEdges` | `int` | constant | Resize from any edge or corner (default is bottom corners only). |
| `scrollBodyX` | `int` | constant | Scroll the body horizontally too, for content wider than the window (most widgets fill the width, so this is off by default). |
| `snapToWindows` | `int` | constant | Dock edges to other windows while dragging. |
| `stackHorizontal` | `int` | constant | Stack body children left-to-right. |
| `stackVertical` | `int` | constant | Stack body children top-to-bottom. |
| `unsaved` | `int` | constant | Title bar draws a modified dot, left of the close / hide boxes. |

