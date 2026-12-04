# Enum.PathSearchType

*Squirrel (house API) · namespace*

Which strategy-map pathfinding search to run - what the search is allowed to walk through and what it is looking for.

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `avoidZoc` | `int` | constant | Route around enemy zones of control. |
| `direct` | `int` | constant | Direct route, ignoring most constraints. |
| `ignoreZoc` | `int` | constant | Ignore zones of control. |
| `landingPoints` | `int` | constant | Find places a fleet can land an army. |
| `militaryAccess` | `int` | constant | Route that respects military access rights. |
| `region` | `int` | constant | Search constrained to one region. |
| `strategic` | `int` | constant | Long-range strategic route. |

