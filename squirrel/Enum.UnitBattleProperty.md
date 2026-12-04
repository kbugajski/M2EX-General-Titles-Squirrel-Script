# Enum.UnitBattleProperty

*Squirrel (house API) · namespace*

Toggleable per-unit battle behaviour. A BIT MASK, not a sequence: combine with arithmetic addition or a bitwise or, and test with a bitwise and.

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `fireAtWill` | `int` | constant | Fire at will: missile troops pick their own targets. |
| `guardMode` | `int` | constant | Guard mode: the unit holds its position instead of pursuing. |
| `skirmish` | `int` | constant | Skirmish mode: the unit backs away from approaching melee. |

