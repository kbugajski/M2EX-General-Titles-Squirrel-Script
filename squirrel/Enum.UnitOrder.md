# Enum.UnitOrder

*Squirrel (house API) · namespace*

The order a unit is currently executing. WARNING: every value from 10 up is shifted by one against our engine, which has an extra attack-move order - see idocs/part3/ENUMS.md.

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `attackBuilding` | `int` | constant | Attacking a building. |
| `attackEngine` | `int` | constant | Attacking a siege engine. |
| `attackUnit` | `int` | constant | Attacking a unit. |
| `changeFormation` | `int` | constant | Changing formation. |
| `changeFormationClose` | `int` | constant | Closing up its formation. |
| `changeFormationWidth` | `int` | constant | Changing formation width. |
| `changeMeleeState` | `int` | constant | Changing melee state - guard mode on or off. |
| `changeSpeed` | `int` | constant | Changing between walk and run. |
| `collectEngine` | `int` | constant | Manning a siege engine. |
| `dropEngine` | `int` | constant | Abandoning a siege engine. |
| `feignRout` | `int` | constant | Feigning a rout. |
| `halt` | `int` | constant | Halting. |
| `hide` | `int` | constant | Hiding. |
| `idle` | `int` | constant | Idle. Never actually assigned to a unit; it exists so a script has a name for "no order". |
| `move` | `int` | constant | Moving to a position. |
| `moveIntoPlayableArea` | `int` | constant | Moving back inside the playable area. |
| `setupEngine` | `int` | constant | Setting up a siege engine. |
| `turn` | `int` | constant | Turning on the spot. |
| `useAbility` | `int` | constant | Using a special ability. |
| `withdraw` | `int` | constant | Withdrawing from the battlefield. |

