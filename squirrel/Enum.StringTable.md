# Enum.StringTable

*Squirrel (house API) · namespace*

Localisation tables, for scripting.textTable / scripting.setTextTable. House-only - EOP has no equivalent, so this publishes under the Squirrel Enum table and not as a Lua global. Which tables exist depends on the game; asking for one this game lacks reads empty.

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `battle` | `int` | constant | battle.txt. |
| `battleEd` | `int` | constant | battle_ed.txt, the battle editor's table. |
| `diplomacy` | `int` | constant | diplomacy.txt. |
| `diplomacySpeech` | `int` | constant | diplomacy_speech.txt. Medieval only; reads empty on Rome. |
| `expanded` | `int` | constant | expanded.txt (expanded_bi.txt on Rome) - the table game.text reads. |
| `frontend` | `int` | constant | The menu table (menu_english.txt). |
| `missions` | `int` | constant | missions.txt. Medieval only; reads empty on Rome. |
| `shared` | `int` | constant | shared.txt. |
| `strat` | `int` | constant | The strat-screen table - the one game.stratText reads. |
| `tooltips` | `int` | constant | tooltips.txt - the TMT_* keys the strat labels and scrolls read. |

