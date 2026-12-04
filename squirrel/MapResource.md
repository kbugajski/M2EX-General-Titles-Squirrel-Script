# MapResource

*Squirrel (house API) · type*

A trade resource standing on the map. Addressed by its tile.

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `generation` | `int` | read-only | The slot's reuse counter; 0 for the id-addressed types. Together with index it is the reference's whole identity, and it is what makes a stale reference detectable after the slot is handed to a different object. |
| `hasMine` | `bool` | read-only | Whether the type can have a mine. |
| `id` | `int` | read-only | The resource type index. |
| `image` | `string` | read-only | The resource's icon path. |
| `index` | `int` | read-only | The object's slot in its verification table. For the id-addressed types (Faction, Region) this is the id itself. |
| `mineBuilt` | `bool` | read-only | Whether the mine is built. |
| `regionId` | `int` | read-only | The region it counts towards. |
| `settlement` | `Settlement?` | read/write | The settlement working this resource. |
| `valid` | `bool` | read-only | True while the object this reference names is still alive. Every other member of a dead reference reads null; reading one is never an error. |
| `value` | `int` | read-only | The resource's trade value. |
| `x` | `int` | read-only | The resource's tile x. |
| `y` | `int` | read-only | The resource's tile y. |

## Methods

### isValid

```
MapResource.isValid() -> bool
```

The `valid` property, for callers who prefer a call.

**Returns** `bool` — True while the object is still alive.

