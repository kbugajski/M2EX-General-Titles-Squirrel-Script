# Enum.UiContext

*Squirrel (house API) · namespace*

Which UI surface is live, as BIT values for UI.context(). One single-stage bit is set at a time; the composite members are ors of those, so a gate can accept a group with one & and not have to change when a stage is added.

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `battleAny` | `int` | constant | Every battle stage, prebattle and results scroll included. |
| `battleConflict` | `int` | constant | The battle proper - the only stage where everything is live. |
| `battleDeploy` | `int` | constant | Deployment: the battlefield is built, the fighting has not started. |
| `battleEnded` | `int` | constant | The end phase. Units are still live; the campaign is not back. |
| `battleLive` | `int` | constant | battleDeploy \| battleConflict - the battlefield is real. |
| `battleReplay` | `int` | constant | A saved battle replaying itself; the engine's own replay UI owns the screen. |
| `campaign` | `int` | constant | Campaign map, the player's own turn. |
| `campaignInit` | `int` | constant | The strat UI exists but the world has not finished its first call. |
| `campaignLive` | `int` | constant | campaign \| campaignOtherTurn - the map is up and drawable. |
| `campaignOtherTurn` | `int` | constant | Campaign map during someone else's turn - drawn, but no input. |
| `loading` | `int` | constant | A loading bar is up. Nothing is safe to read or draw over. |
| `menu` | `int` | constant | No live game surface: frontend, or between handlers. |
| `noGame` | `int` | constant | menu \| loading \| transition - nothing to draw over. |
| `postBattleScroll` | `int` | constant | The results scroll, after the battle has finished. |
| `prebattle` | `int` | constant | The prebattle scroll. A battle is SET UP but has no soldiers yet. |
| `transition` | `int` | constant | The cross-fade between two handlers. |

