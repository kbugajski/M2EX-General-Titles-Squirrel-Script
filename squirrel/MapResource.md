# MapResource

*Squirrel (house API) · type*

A trade resource standing on the map. Addressed by its tile.

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `displayName` | `string` | read-only | The resource's name as the player sees it, honouring a modded localised_name. |
| `generation` | `int` | read-only | The slot's reuse counter; 0 for the id-addressed types. Together with index it is the reference's whole identity, and it is what makes a stale reference detectable after the slot is handed to a different object. |
| `hasMine` | `bool` | read-only | Whether the type can have a mine. |
| `id` | `int` | read-only | The resource type index. |
| `image` | `string` | read-only | The resource's icon path. |
| `index` | `int` | read-only | The object's slot in its verification table. For the id-addressed types (Faction, Region) this is the id itself. |
| `mineBuilt` | `bool` | read-only | Whether the mine is built. |
| `regionId` | `int` | read-only | The region it counts towards. |
| `settlement` | `Settlement?` | read/write | The settlement working this resource. |
| `tooltip` | `string` | read-only | The resource's tooltip text, already resolved: the mine variant while it is being mined, then a localised_tooltip override, then the plain one, then the name. |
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

### moveTo

```
MapResource.moveTo(x: int, y: int) -> bool
```

Move the resource to another tile, carrying the owning region's resource list, its resource-type mask and the settlement that works it. Refused when the tile cannot hold a resource by the engine's own placement rule. The move is saved. A `MapResource` is keyed on the resource's TILE, so the one you are holding names the old tile after this returns.

| Parameter | Type | Description |
| --- | --- | --- |
| `x` | `int` |  |
| `y` | `int` |  |

**Returns** `bool` — false when the move was refused.

