# MoveDigestFort

*Squirrel (house API) · type*

A fort inside a character's movement range.

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `fort` | `Fort?` | read-only | The fort. |
| `moveCost` | `float` | read-only | What it costs to get to it, or to the cheapest tile next to it when the flood cannot enter. |
| `ownFaction` | `bool` | read-only | Whether it is this character's faction's. |
| `strength` | `int` | read-only | The garrison's strength, 0 when there is none. |
| `turns` | `int` | read-only | How many turns to get there. 1 means this turn. |

