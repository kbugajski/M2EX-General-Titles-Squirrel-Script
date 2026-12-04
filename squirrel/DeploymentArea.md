# DeploymentArea

*Squirrel (house API) · type*

A polygon a side's units may be placed in. Entirely engine-built, so entirely read-only.

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `centreX` | `float` | read-only | Its centre. |
| `centreY` | `float` | read-only | Its centre. |
| `generation` | `int` | read-only | The slot's reuse counter; 0 for the id-addressed types. Together with index it is the reference's whole identity, and it is what makes a stale reference detectable after the slot is handed to a different object. |
| `height` | `int` | read-only | Its height in world units. |
| `index` | `int` | read-only | The object's slot in its verification table. For the id-addressed types (Faction, Region) this is the id itself. |
| `pointCount` | `int` | read-only | How many points make up the outline. |
| `valid` | `bool` | read-only | True while the object this reference names is still alive. Every other member of a dead reference reads null; reading one is never an error. |
| `width` | `int` | read-only | Its width in world units. |

## Methods

### isValid

```
DeploymentArea.isValid() -> bool
```

The `valid` property, for callers who prefer a call.

**Returns** `bool` — True while the object is still alive.

### point

```
DeploymentArea.point(index: int) -> table?
```

One outline point, 0-based, as a read-only table with x and y.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` | 0 .. pointCount-1. |

**Returns** `table?` — null when out of range.

