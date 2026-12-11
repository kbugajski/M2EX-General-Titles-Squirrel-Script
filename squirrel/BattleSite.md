# BattleSite

*Squirrel (house API) · type*

A famous battle marker. Addressed by its tile.

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `attackerWon` | `bool` | read-only | Whether the attacker was the winner. |
| `generation` | `int` | read-only | The slot's reuse counter; 0 for the id-addressed types. Together with index it is the reference's whole identity, and it is what makes a stale reference detectable after the slot is handed to a different object. |
| `index` | `int` | read-only | The object's slot in its verification table. For the id-addressed types (Faction, Region) this is the id itself. |
| `loser` | `string` | read-only | Who lost. |
| `loserFaction` | `string` | read-only | The loser's faction, as it is displayed. |
| `size` | `int` | read-only | How big the battle was. |
| `valid` | `bool` | read-only | True while the object this reference names is still alive. Every other member of a dead reference reads null; reading one is never an error. |
| `victor` | `string` | read-only | Who won. |
| `victorFaction` | `string` | read-only | The winner's faction, as it is displayed. |
| `x` | `int` | read-only | The battle's tile x. |
| `y` | `int` | read-only | The battle's tile y. |
| `year` | `string` | read-only | The year, already written out the way the game writes it. |

## Methods

### isValid

```
BattleSite.isValid() -> bool
```

The `valid` property, for callers who prefer a call.

**Returns** `bool` — True while the object is still alive.

