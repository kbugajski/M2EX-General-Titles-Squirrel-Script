# MoveDigestArmy

*Squirrel (house API) · type*

A field army inside a character's movement range. One per character that commands a stack.

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `army` | `Army?` | read-only | The army. |
| `moveCost` | `float` | read-only | What it costs to reach it, or to reach the cheapest tile next to it. |
| `ownFaction` | `bool` | read-only | Whether it is the same faction. |
| `strength` | `int` | read-only | Its total strength. |
| `turns` | `int` | read-only | How many turns to get there. 1 means this turn. |

