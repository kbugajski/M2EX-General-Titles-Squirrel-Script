# MoveDigestTile

*Squirrel (house API) · type*

One tile a character can actually walk to.

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `moveCost` | `float` | read-only | What the flood charged to get here. Accurate for the first turn of movement and an approximation past that. |
| `tile` | `Tile?` | read-only | The tile. |
| `turns` | `int` | read-only | How many turns it takes. At least 1, never more than the digest's `turns`. |
| `x` | `int` | read-only | Its coordinates. |
| `y` | `int` | read-only | Its coordinates. |

