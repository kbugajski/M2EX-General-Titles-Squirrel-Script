# Enum.SelectMode

*Squirrel (house API) · namespace*

How unit:select folds a unit into the current selection. The engine's own selection path reads the live ctrl/shift keys; a script click has none, so it says which it means.

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `add` | `int` | constant | Keep the rest of the selection and add this one. |
| `replace` | `int` | constant | Drop the rest of the selection and select this one. |
| `toggle` | `int` | constant | Keep the rest of the selection and flip this one. |

