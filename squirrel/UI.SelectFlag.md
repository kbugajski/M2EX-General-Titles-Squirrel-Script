# UI.SelectFlag

*Squirrel (house API) · namespace*

Select config flags for UI.select(label, w, h, x, y, flags).

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `list` | `int` | constant | Always-open framed list in the flow instead of a dropdown - no box, no caret; the widget IS the list. |
| `multi` | `int` | constant | Check several options instead of picking one; the closed box shows the choice or "N selected". |
| `noArrow` | `int` | constant | Hide the dropdown caret and give its span back to the option text (ImGui NoArrowButton). |
| `noPreview` | `int` | constant | The closed box shows only the arrow, not the current value - an icon-only dropdown, or one whose value is displayed elsewhere. |
| `rangeCheck` | `int` | constant | multi only: shift-click checks the whole run of rows since the last one clicked. |

