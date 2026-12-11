# UI.Debug

*Squirrel (house API) · namespace*

Render debug overlay flags for UI.debug(...).

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `clips` | `int` | constant | Outline every scissor rect pushed this frame - the usual reason a widget draws nothing while looking correct. |
| `handles` | `int` | constant | Handle + type label on each rect (implies rects). |
| `hover` | `int` | constant | Inspector: outline the deepest widget under the cursor and read out its handle, type and rect. |
| `rects` | `int` | constant | Outline every widget, tinted by nesting depth; hidden ones faintly. |
| `stats` | `int` | constant | Corner readout: root count, widget count, scissor count, whether a text field holds focus. |

