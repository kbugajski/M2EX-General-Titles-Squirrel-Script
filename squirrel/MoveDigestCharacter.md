# MoveDigestCharacter

*Squirrel (house API) · type*

A character inside another character's movement range.

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `character` | `Character?` | read-only | The character found. |
| `moveCost` | `float` | read-only | What it costs to reach it, or to reach the cheapest tile next to it - a hostile stack's tile is one the flood cannot enter. |
| `ownFaction` | `bool` | read-only | Whether it is the same faction. |
| `strength` | `int` | read-only | The strength of the stack it COMMANDS, 0 for an agent or for a general merely travelling with someone else's army. |
| `turns` | `int` | read-only | How many turns to get there. 1 means this turn. |

