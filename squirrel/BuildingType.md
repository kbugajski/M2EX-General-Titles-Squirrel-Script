# BuildingType

*Squirrel (house API) · type*

One building chain from the buildings database - `market`, `hinterland_roads`. Addressed by its record index, which is stable for the process and across save/load on the same data files, so it is safe in `persistent`.

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `generation` | `int` | read-only | The slot's reuse counter; 0 for the id-addressed types. Together with index it is the reference's whole identity, and it is what makes a stale reference detectable after the slot is handed to a different object. |
| `index` | `int` | read-only | The object's slot in its verification table. For the id-addressed types (Faction, Region) this is the id itself. |
| `valid` | `bool` | read-only | True while the object this reference names is still alive. Every other member of a dead reference reads null; reading one is never an error. |

## Methods

### isValid

```
BuildingType.isValid() -> bool
```

The `valid` property, for callers who prefer a call.

**Returns** `bool` — True while the object is still alive.

