# UI.Font

*Squirrel (house API) · namespace*

Style FONT-role tokens for setStyle / pushStyle - a font id, or a face NAME string as UI.fonts() reports it (0 = widget default).

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `body` | `int` | constant | THE text face: read by every widget that draws text and by the immediate items UI.text / textColoured / textDisabled. |
| `heading` | `int` | constant | The face a heading draws in: window titles, table headers, tab captions, tree and collapse headers. |
| `mono` | `int` | constant | The fixed-pitch face a log view and the multi-line editor draw in. |
| `small` | `int` | constant | The secondary/small face, for text a widget deliberately draws smaller than its body: progress readout, slider value, separator caption, table cells, textOutput and inputMultiline. |

