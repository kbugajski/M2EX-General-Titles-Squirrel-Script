# TerrainLine

*Squirrel (house API) · type*

One segment of a ridge line. Built when the battle map opens and never moved, so entirely read-only.

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `endX` | `float` | read-only | The segment's end. |
| `endY` | `float` | read-only | The segment's end height. |
| `endZ` | `float` | read-only | The segment's end. |
| `generation` | `int` | read-only | The slot's reuse counter; 0 for the id-addressed types. Together with index it is the reference's whole identity, and it is what makes a stale reference detectable after the slot is handed to a different object. |
| `index` | `int` | read-only | The object's slot in its verification table. For the id-addressed types (Faction, Region) this is the id itself. |
| `nextSegment` | `TerrainLine?` | read-only | The segment joined to this one's end, or null. |
| `previousSegment` | `TerrainLine?` | read-only | The segment joined to this one's start, or null. |
| `startX` | `float` | read-only | The segment's start. x and z are the ground plane, y is the height. |
| `startY` | `float` | read-only | The segment's start height. |
| `startZ` | `float` | read-only | The segment's start. |
| `valid` | `bool` | read-only | True while the object this reference names is still alive. Every other member of a dead reference reads null; reading one is never an error. |

## Methods

### isValid

```
TerrainLine.isValid() -> bool
```

The `valid` property, for callers who prefer a call.

**Returns** `bool` — True while the object is still alive.

