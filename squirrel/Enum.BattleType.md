# Enum.BattleType

*Squirrel (house API) · namespace*

The kind of engagement a battle is. The engine calls this the conflict type and has four more values past the ones EOP names, for conflicts that are reported to the strategy map but never generate a battle.

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `ambushFail` | `int` | constant | An ambush that was spotted. |
| `ambushSuccess` | `int` | constant | An ambush that was sprung successfully. |
| `meetEnemy` | `int` | constant | A meeting engagement. |
| `naval` | `int` | constant | A naval battle. |
| `open` | `int` | constant | An ordinary field battle. |
| `sally` | `int` | constant | A sally out of a besieged settlement. |
| `siege` | `int` | constant | A settlement assault. |
| `withdrawal` | `int` | constant | A withdrawal. |

