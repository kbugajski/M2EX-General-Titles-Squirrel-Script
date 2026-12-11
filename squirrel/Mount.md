# Mount

*Squirrel (house API) · type*

One record of descr_mount.txt - the physical description of a mount. Addressed by its record index, which is stable for the process: the database is filled once at startup and never compacted.

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `bannerHeight` | `float` | read/write | Height the unit banner floats at above the rider. |
| `buoyancyOffset` | `float` | read/write | Vertical offset applied when the mount is in water. |
| `elephantAttackDelay` | `float` | read/write | Seconds between the elephant's own attacks. |
| `elephantDeadRadius` | `float` | read/write | Collision radius of the elephant's corpse. |
| `elephantRiderCount` | `int` | read/write | How many riders the howdah carries. Capped at 15: the seat array is exactly that long and the placement code walks this count. |
| `elephantRootNodeHeight` | `float` | read/write | Height of the elephant's root node above the ground. |
| `elephantTuskRadius` | `float` | read/write | Radius of the tusk collision volume. |
| `elephantTuskZ` | `float` | read/write | Forward offset of the tusk collision volume. |
| `generation` | `int` | read-only | The slot's reuse counter; 0 for the id-addressed types. Together with index it is the reference's whole identity, and it is what makes a stale reference detectable after the slot is handed to a different object. |
| `height` | `float` | read/write | Collision height. |
| `index` | `int` | read-only | The object's slot in its verification table. For the id-addressed types (Faction, Region) this is the id itself. |
| `mass` | `float` | read/write | Mass, for the charge impact solver. Zero or negative is refused - the solver divides by it. |
| `model` | `string` | read/write | The skeleton / rig this mount uses. Writing it re-runs the model link for this record. ⚠ Inert on a chariot or scorpion cart: those are rendered from their draught horse's record, so the write lands and reads back but nothing on screen changes until the record is moved to a non-towed class. |
| `mountClass` | `int` | read/write | 0 horse, 1 camel, 2 elephant, 3 chariot, 4 scorpion cart, 5 none. The write redoes the model link the new class implies. ⚠ Moving INTO chariot or scorpion cart needs the record's descr_mount horse type to already name a mount of class horse - nothing here can set that, so a record that was never a chariot in the file is refused. |
| `name` | `string` | read/write | The internal name. Writing it renames the record and rebuilds the by-name index, but every EDU `mount` line naming the old one stops resolving. Refused when the new name is already taken. |
| `offsetY` | `float` | read/write | Offset of the collision box along the mount. Medieval II only; reads 0 on Rome, whose record has no such field. |
| `radius` | `float` | read/write | Collision radius, which is also the formation spacing floor. Negative refused. |
| `radiusX` | `float` | read/write | Collision half-extent across. |
| `radiusY` | `float` | read/write | Collision half-extent along. |
| `riderOffset` | `table` | read-only | The rider's seat offset, as { x, y, z }. A snapshot: write it with `setRiderOffset`. |
| `rootNodeHeight` | `float` | read/write | Height of the mount's root node above the ground. The horse block's - an elephant uses `elephantRootNodeHeight`. |
| `valid` | `bool` | read-only | True while the object this reference names is still alive. Every other member of a dead reference reads null; reading one is never an error. |

## Methods

### elephantRiderSeat

```
Mount.elephantRiderSeat(index: int) -> table?
```

One rider's seat in the howdah, as { x, y, z }. Null when the index is outside `elephantRiderCount`.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` | 0-based rider slot. |

**Returns** `table?` — The seat, or null.

### isValid

```
Mount.isValid() -> bool
```

The `valid` property, for callers who prefer a call.

**Returns** `bool` — True while the object is still alive.

### setElephantRiderSeat

```
Mount.setElephantRiderSeat(index: int, x: float, y: float, z: float) -> bool
```

Move one rider's seat in the howdah.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` | 0-based rider slot. |
| `x` | `float` | Across the elephant. |
| `y` | `float` | Up. |
| `z` | `float` | Along the elephant. |

**Returns** `bool` — False when the slot is out of range.

### setRiderOffset

```
Mount.setRiderOffset(x: float, y: float, z: float) -> bool
```

Move the rider's seat.

| Parameter | Type | Description |
| --- | --- | --- |
| `x` | `float` | Across the mount. |
| `y` | `float` | Up. |
| `z` | `float` | Along the mount. |

**Returns** `bool` — True when the write happened.

