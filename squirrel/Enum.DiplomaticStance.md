# Enum.DiplomaticStance

*Squirrel (house API) · namespace*

The 0-600 attitude ladder the AI keeps toward another faction, and the word the strat tooltips put in brackets after a settlement or army name. Distinct from DiplomaticRelation, which is the formal treaty state.

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `allied` | `int` | constant | The AI treats the faction as an ally. |
| `atWar` | `int` | constant | At war. |
| `hostile` | `int` | constant | Aggressive; the AI sends a warning at this level. |
| `neutral` | `int` | constant | Indifferent. |
| `suspicious` | `int` | constant | Wary; the AI sends a warning at this level. |

