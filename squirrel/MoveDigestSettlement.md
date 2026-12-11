# MoveDigestSettlement

*Squirrel (house API) · type*

A settlement inside a character's movement range.

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `moveCost` | `float` | read-only | What it costs to get to it. When the flood cannot ENTER the tile - an enemy settlement is exactly that - this is the cheapest reachable tile NEXT to it, so the number answers 'can I act on it' rather than 'can I stand there'. Already adjacent reads as 0. |
| `ownFaction` | `bool` | read-only | Whether it is this character's faction's. |
| `settlement` | `Settlement?` | read-only | The settlement. |
| `strength` | `int` | read-only | The garrison's strength, 0 when there is none. |
| `turns` | `int` | read-only | How many turns to get there. 1 means this turn, with the movement points in hand. |

