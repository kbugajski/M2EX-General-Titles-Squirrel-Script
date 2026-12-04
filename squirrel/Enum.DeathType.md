# Enum.DeathType

*Squirrel (house API) · namespace*

How a character left the game. Also covers removals that are not deaths.

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `acquired` | `int` | constant | A merchant removed because a rival acquired him - not a death. |
| `alive` | `int` | constant | Not dead - the character is still in play. |
| `assassinated` | `int` | constant | Killed by an assassin. |
| `bribed` | `int` | constant | Removed by a successful bribe - not a death. |
| `captainRemoval` | `int` | constant | Removed because the captain was no longer needed - not a death. |
| `denounced` | `int` | constant | Denounced - not a death. |
| `diedInBattle` | `int` | constant | Killed in battle. |
| `diedInDisaster` | `int` | constant | Killed by a disaster event. |
| `diedNatural` | `int` | constant | Died of old age or natural causes. |
| `disbanded` | `int` | constant | Disbanded - not a death. |
| `disgraced` | `int` | constant | Removed in disgrace - not a death. |
| `executed` | `int` | constant | Executed. |
| `executedPrisoner` | `int` | constant | Executed while a prisoner. |
| `incompatibleFaction` | `int` | constant | Removed because the character's faction no longer exists - not a death. |
| `married` | `int` | constant | A princess removed because she married - not a death. |
| `plague` | `int` | constant | Died of the plague. |
| `poisoned` | `int` | constant | Poisoned. |
| `removedForRetraining` | `int` | constant | Removed while retraining - not a death. |
| `retired` | `int` | constant | Retired - not a death. |
| `starvation` | `int` | constant | Starved, typically in a besieged settlement. |
| `sunk` | `int` | constant | Went down with a sunk ship. |

