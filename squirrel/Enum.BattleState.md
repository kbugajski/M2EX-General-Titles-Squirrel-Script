# Enum.BattleState

*Squirrel (house API) · namespace*

Which phase of a battle is running.

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `conflict` | `int` | constant | The battle itself. |
| `delay` | `int` | constant | A hold before deployment starts. |
| `deployment` | `int` | constant | Deployment. |
| `deploymentPlayer2` | `int` | constant | The second player's deployment, in a hotseat or multiplayer battle. |
| `notInBattle` | `int` | constant | No battle is running. |
| `preBattle` | `int` | constant | Before the battle proper - the pre-battle scroll. |
| `pursuit` | `int` | constant | The pursuit phase after the scroll. |
| `victoryScroll` | `int` | constant | The post-battle scroll. |

