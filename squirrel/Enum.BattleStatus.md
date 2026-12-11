# Enum.BattleStatus

*Squirrel (house API) · namespace*

What a unit is doing right now, as BIT values for the unit.battleStatus mask - more than one is true at a time. The native card does NOT draw them all: it keeps one changer for movement and one for everything else, and each shows a single icon that swaps to the next set bit every 3 seconds. A card drawn to match should cycle too.

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `aiLinked` | `int` | constant | Handed to the battle AI. |
| `attackingMelee` | `int` | constant | In melee. |
| `attackingMissile` | `int` | constant | Shooting at something. |
| `berserk` | `int` | constant | Berserk. |
| `fightingToTheDeath` | `int` | constant | Will not rout. |
| `hasLadders` | `int` | constant | Carrying ladders. |
| `hasRam` | `int` | constant | Carrying a ram. |
| `hasSiegeTower` | `int` | constant | Carrying a siege tower. |
| `hiding` | `int` | constant | Hidden. |
| `infighting` | `int` | constant | Fighting among themselves. |
| `routing` | `int` | constant | Routing. |
| `running` | `int` | constant | Moving at running pace. |
| `runningAmok` | `int` | constant | Out of control - elephants and the like. |
| `sapping` | `int` | constant | Digging a sap. |
| `swimming` | `int` | constant | In deep water. |
| `underMissileAttack` | `int` | constant | Taking missile fire. |
| `walking` | `int` | constant | Moving at walking pace. |
| `wavering` | `int` | constant | About to rout. |
| `withdrawing` | `int` | constant | Leaving the battle. |

