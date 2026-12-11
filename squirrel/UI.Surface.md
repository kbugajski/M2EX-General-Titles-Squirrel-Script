# UI.Surface

*Squirrel (house API) · namespace*

Style SURFACE/background tokens for setStyle / pushStyle (colour or texture).

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `button` | `int` | constant | Button face. |
| `buttonActive` | `int` | constant | Button face pressed (unset = derived). |
| `buttonArrow` | `int` | constant | A button's chevron, once buttonArrow set a direction. |
| `buttonHovered` | `int` | constant | Button face hovered (unset = derived). |
| `checkboxBox` | `int` | constant | The checkbox's tick box. |
| `checkboxMark` | `int` | constant | The checkbox's tick. |
| `frameBg` | `int` | constant | Input / checkbox / slider / combo background. |
| `frameBgActive` | `int` | constant | Frame bg active/focused (unset = derived). |
| `frameBgHovered` | `int` | constant | Frame bg hovered (unset = derived). |
| `header` | `int` | constant | Collapsing header / tree / selectable / menu item. |
| `headerActive` | `int` | constant | Header pressed (unset = derived). |
| `headerHovered` | `int` | constant | Header hovered (unset = derived). |
| `menuBar` | `int` | constant | The strip a UI.menuBar draws itself on. |
| `panel` | `int` | constant | Panel body. |
| `panelAlt` | `int` | constant | Alt panel / raised surface. |
| `popup` | `int` | constant | Popup / dropdown / menu / tooltip body. |
| `progressTrack` | `int` | constant | A progress bar's background. |
| `radioBox` | `int` | constant | The radio's circle. |
| `radioDot` | `int` | constant | The radio's selected dot. |
| `scrollArrowEnd` | `int` | constant | Down / right scroll button. |
| `scrollArrowStart` | `int` | constant | Up / left scroll button. |
| `scrollGrabber` | `int` | constant | The scroll grabber. |
| `scrollbar` | `int` | constant | Scrollbar track. |
| `selectArrow` | `int` | constant | The select's dropdown arrow. |
| `sliderArrowEnd` | `int` | constant | A slider's up / right end button, drawn only with UI.Cap.sliderArrows on. |
| `sliderArrowStart` | `int` | constant | A slider's down / left end button, drawn only with UI.Cap.sliderArrows on. |
| `sliderGrabber` | `int` | constant | A slider's handle. Unset, it draws as UI.Colour.sliderGrab. |
| `sliderTrack` | `int` | constant | A slider's groove. Unset, it draws as frameBg does. |
| `sunken` | `int` | constant | Sunken well (inputs, logs). |
| `tab` | `int` | constant | Tab in a tab bar. |
| `tabActive` | `int` | constant | Active tab (unset = derived). |
| `tabBar` | `int` | constant | The strip a tab row sits in, behind the tabs themselves. |
| `tabFirst` | `int` | constant | The FIRST tab in a strip (unset = tab). |
| `tabFirstActive` | `int` | constant | The first tab while it is the active one (unset = tabActive). |
| `tabHovered` | `int` | constant | Tab hovered (unset = derived). |
| `tabLast` | `int` | constant | The LAST tab in a strip (unset = tab). A one-tab strip is the first, not the last. |
| `tabLastActive` | `int` | constant | The last tab while it is the active one (unset = tabActive). |
| `tableHeader` | `int` | constant | Table header row. |
| `tableRowBg` | `int` | constant | Table row (even). |
| `tableRowBgAlt` | `int` | constant | Table row (odd / zebra). |
| `titleBar` | `int` | constant | Window title bar. |
| `titleBarActive` | `int` | constant | Title bar while hovered (unset = derived). |
| `titleBarCollapsed` | `int` | constant | Title bar when collapsed (unset = same as titleBar). |
| `tooltip` | `int` | constant | The box behind a tooltip, text and beginTooltip body alike. |
| `treeArrowClosed` | `int` | constant | The tree / collapse arrow when the node is CLOSED. |
| `treeArrowOpen` | `int` | constant | The same, for an OPEN node - the built-in "-". |
| `window` | `int` | constant | Window body. |

