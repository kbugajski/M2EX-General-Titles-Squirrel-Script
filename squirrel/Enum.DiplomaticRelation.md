# Enum.DiplomaticRelation

*Squirrel (house API) · namespace*

Diplomatic relation kinds, as `campaign:checkDipStance` and `campaign:setDipStance` take them. These are relation FLAGS, not the 0-600 attitude scale the engine calls DIPLOMATIC_STANCE.

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `alliance` | `int` | constant | The two factions are allied. |
| `peace` | `int` | constant | The two factions are at peace. |
| `suzerain` | `int` | constant | One faction is the other's suzerain (protectorate relationship). |
| `trade` | `int` | constant | The two factions have trade rights. Does not report trade rights that were set up at game start. |
| `war` | `int` | constant | The two factions are at war. |

