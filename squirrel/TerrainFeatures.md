# TerrainFeatures

*Squirrel (house API) · type*

The AI's read of the battlefield: the hills worth defending, the ridge lines that bound them, and the playable area's dimensions.

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `generation` | `int` | read-only | The slot's reuse counter; 0 for the id-addressed types. Together with index it is the reference's whole identity, and it is what makes a stale reference detectable after the slot is handed to a different object. |
| `hillCount` | `int` | read-only | How many hills. |
| `index` | `int` | read-only | The object's slot in its verification table. For the id-addressed types (Faction, Region) this is the id itself. |
| `length` | `float` | read-only | The playable area's height. |
| `lengthHalf` | `float` | read-only | Half of it. |
| `lengthOnePercent` | `float` | read-only | One percent of the height. |
| `lineCount` | `int` | read-only | How many ridge line segments. |
| `valid` | `bool` | read-only | True while the object this reference names is still alive. Every other member of a dead reference reads null; reading one is never an error. |
| `width` | `float` | read-only | The playable area's width. |
| `widthHalf` | `float` | read-only | Half of it. |
| `widthOnePercent` | `float` | read-only | One percent of the width - the unit the AI's distance thresholds are in. |

## Methods

### hill

```
TerrainFeatures.hill(index: int) -> TerrainHill?
```

A hill by index, 0-based.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` |  |

**Returns** `TerrainHill?`

### isValid

```
TerrainFeatures.isValid() -> bool
```

The `valid` property, for callers who prefer a call.

**Returns** `bool` — True while the object is still alive.

### line

```
TerrainFeatures.line(index: int) -> TerrainLine?
```

A ridge line segment by index, 0-based.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` |  |

**Returns** `TerrainLine?`

