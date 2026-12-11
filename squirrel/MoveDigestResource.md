# MoveDigestResource

*Squirrel (house API) · type*

A map resource a character can reach and stand on.

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `moveCost` | `float` | read-only | What it costs to stand on it. No next-to fallback: this is always a tile the flood actually entered. |
| `ownFaction` | `bool` | read-only | Whether the TILE is under this character's faction's influence - a resource has no owner of its own. |
| `resource` | `MapResource?` | read-only | The resource. |
| `turns` | `int` | read-only | How many turns to get there. 1 means this turn. |

