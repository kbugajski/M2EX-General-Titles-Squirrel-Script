# Enum.AttackFlag

*Squirrel (house API) · namespace*

One boolean property of a weapon slot, for unitType.attackFlag and setAttackFlag.

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `area` | `int` | constant | Damages everything near the point of impact. |
| `armourPiercing` | `int` | constant | Halves the target's armour. |
| `bodyLaunching` | `int` | constant | Launches the bodies it kills. |
| `bodyPiercing` | `int` | constant | A missile that punches through the man it hits. |
| `fire` | `int` | constant | Incendiary: sets fires and frightens horses. |
| `lightSpear` | `int` | constant | A light spear: half the charge bonus against cavalry. |
| `longPike` | `int` | constant | Long pike: full pike reach and the pike formation depth. |
| `missile` | `int` | constant | A ranged weapon. |
| `precursor` | `int` | constant | A precursor weapon: thrown once, just before contact. The engine counts a slot as ranged when it is missile OR precursor. |
| `shieldPiercing` | `int` | constant | Ignores the target's shield. Rome only - reads null on Medieval. |
| `shortPike` | `int` | constant | Short pike: the shorter of the two pike reaches. |
| `spear` | `int` | constant | A spear: full charge bonus against cavalry. |
| `thrown` | `int` | constant | The missile is thrown rather than shot. |
| `valid` | `int` | constant | The slot is in use at all - the engine's own is_valid bit, which its own stat display tests before it reads the engine, mount or animal block. |

