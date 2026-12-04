# Enum.BattleAiObjective

*Squirrel (house API) · namespace*

One concrete objective under the battle AI's plan. Several are live at once, each owning a detachment of units.

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `ambush` | `int` | constant | Lie in ambush. |
| `assaultCrossing` | `int` | constant | Force a river crossing. |
| `attackEnemyBattleGroup` | `int` | constant | Attack a specific enemy battlegroup. |
| `attackModel` | `int` | constant | Attack a specific model on the map, such as a gate or a wall section. |
| `attackSettlement` | `int` | constant | Assault a settlement. |
| `bombard` | `int` | constant | Artillery only: bombard a target. |
| `defendCrossing` | `int` | constant | Deny a river crossing. |
| `defendLine` | `int` | constant | Hold a line. |
| `defendSettlement` | `int` | constant | Defend a settlement - one objective per settlement. |
| `defendTerrainArea` | `int` | constant | Hold an area of terrain. |
| `defendTerrainForest` | `int` | constant | Hold a forest. |
| `defendTerrainHill` | `int` | constant | Hold a hill line. |
| `invalid` | `int` | constant | No objective - the slot is empty. |
| `moveToPoint` | `int` | constant | Move to a point on the battle map. |
| `sallyOut` | `int` | constant | Sally out of a settlement. |
| `scout` | `int` | constant | Improve visibility of the enemy. |
| `skirmish` | `int` | constant | Harass a specific enemy battlegroup. |
| `supportDefendSettlement` | `int` | constant | Move reinforcements into a settlement being defended. |
| `withdraw` | `int` | constant | Move off the map. |

