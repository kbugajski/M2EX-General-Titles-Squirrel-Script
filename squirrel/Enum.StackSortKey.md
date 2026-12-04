# Enum.StackSortKey

*Squirrel (house API) · namespace*

Sort keys for `army:sortStack`. Plugin-defined ordering, not an engine enum; 0 is reserved as "no further key" so the first key can never be 0.

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `aiUnitValue` | `int` | constant | Sort by the AI's own valuation of the unit. |
| `category` | `int` | constant | Sort by unit category (infantry, cavalry, siege...). |
| `categoryClass` | `int` | constant | Sort by the combined category-and-class classification. |
| `class` | `int` | constant | Sort by unit class (heavy, light, skirmish...). |
| `eduType` | `int` | constant | Sort by the unit's entry in export_descr_unit. |
| `experience` | `int` | constant | Sort by experience chevrons. |
| `soldierCount` | `int` | constant | Sort by the number of soldiers left in the unit. |

