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
| `settlement` | `Settlement?` | read-only | The settlement it hangs off. |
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

