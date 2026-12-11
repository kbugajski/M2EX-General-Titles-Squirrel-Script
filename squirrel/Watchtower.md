# Watchtower

*Squirrel (house API) · type*

A watchtower. Addressed by its tile.

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `blockingArmy` | `Army?` | read/write | The army occupying the tower. |
| `generation` | `int` | read-only | The slot's reuse counter; 0 for the id-addressed types. Together with index it is the reference's whole identity, and it is what makes a stale reference detectable after the slot is handed to a different object. |
| `index` | `int` | read-only | The object's slot in its verification table. For the id-addressed types (Faction, Region) this is the id itself. |
| `owner` | `Faction?` | read/write | Who owns the tower. Writing it runs the handover. |
| `regionId` | `int` | read-only | The region the tower is in. |
| `settlement` | `Settlement?` | read/write | The settlement the tower belongs to - the strat renderer reads it for the faction to draw the tower for. A null is refused: that read is unguarded and would crash the next strat frame. |
| `valid` | `bool` | read-only | True while the object this reference names is still alive. Every other member of a dead reference reads null; reading one is never an error. |
| `x` | `int` | read-only | The tower's tile x. |
| `y` | `int` | read-only | The tower's tile y. |

## Methods

### isValid

```
Watchtower.isValid() -> bool
```

The `valid` property, for callers who prefer a call.

**Returns** `bool` — True while the object is still alive.

### moveTo

```
Watchtower.moveTo(x: int, y: int) -> bool
```

Move the watchtower to another tile, carrying the tile flags, the region's watchtower list, the fog of war, the remembered shrouds and the aerial map. Refused when the tile cannot hold a tower by the engine's own placement rule. A `Watchtower` is keyed on the tower's TILE, so the one you are holding names the old tile after this returns.

| Parameter | Type | Description |
| --- | --- | --- |
| `x` | `int` |  |
| `y` | `int` |  |

**Returns** `bool` — false when the move was refused.

