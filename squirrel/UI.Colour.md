# UI.Colour

*Squirrel (house API) · namespace*

Style COLOUR tokens for setStyle / pushStyle / getStyle.

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `accent` | `int` | constant | Accent (selection, active tab, slider fill). |
| `accentText` | `int` | constant | Text on an accent fill. |
| `border` | `int` | constant | Default border. |
| `borderShadow` | `int` | constant | Drop-shadow / border shadow. |
| `borderStrong` | `int` | constant | A heavier border, for a frame that has to read as the outer edge - the table draws its outer rule with it (TableFlag.bordersOuter). |
| `check` | `int` | constant | Checkbox tick / radio dot. |
| `contrastInkDark` | `int` | constant | The dark ink UI.contrastText answers with over a light background. |
| `contrastInkLight` | `int` | constant | The light ink UI.contrastText answers with over a dark background. |
| `danger` | `int` | constant | Status: danger/error. |
| `imageGlow` | `int` | constant | ADDITIVE state tint on an image. Alpha 0 (the default) draws the art once; any other alpha draws it a SECOND time under additive blend in this colour, which is what the native card's selected look is. Read by UI.image, UI.imageButton and the Image widget - unlike UI.Metric.hoverLighten / pressDarken and an image's own r,g,b,a, which all multiply. |
| `modalDim` | `int` | constant | Modal backdrop dim (use a low alpha). |
| `resizeGrip` | `int` | constant | Window resize grip. |
| `rowHover` | `int` | constant | Hovered row. |
| `rowSel` | `int` | constant | Selected row. |
| `scrollGrab` | `int` | constant | Scrollbar thumb. |
| `scrollGrabActive` | `int` | constant | Scrollbar thumb dragging (unset = derived). |
| `scrollGrabHovered` | `int` | constant | Scrollbar thumb hovered (unset = derived). |
| `separator` | `int` | constant | Separator rule. |
| `sliderGrab` | `int` | constant | Slider handle. |
| `sliderGrabActive` | `int` | constant | Slider handle while dragging (unset = derived). |
| `success` | `int` | constant | Status: success. |
| `surfaceTint` | `int` | constant | The colour every ART-kind surface is modulated by - a sprite, an image, a 9-slice or a 9-patch background. |
| `text` | `int` | constant | Primary text: read by every widget that draws text, and by the immediate item UI.text. |
| `textDisabled` | `int` | constant | Disabled text: read by a disabled widget's text and by the immediate item UI.textDisabled. |
| `textMuted` | `int` | constant | Secondary / dim text: a labelValue's label, an input's placeholder, a separator's caption, the collapse and tree +/- marks, a select's arrow and empty-list row. |
| `textOutline` | `int` | constant | Colour and alpha of the text outline drawn while UI.Cap.textOutline is on. |
| `textSelected` | `int` | constant | Selected-text highlight. |
| `textShadow` | `int` | constant | Colour and alpha of the text shadow drawn while UI.Cap.textShadow is on. |
| `tooltipBorder` | `int` | constant | Tooltip OUTLINE, at UI.Metric.borderTooltip thickness. |
| `tooltipText` | `int` | constant | Tooltip TEXT. |
| `warning` | `int` | constant | Status: warning. |

