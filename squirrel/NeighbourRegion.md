# NeighbourRegion

*Squirrel (house API) · type*

A land frontier between two regions. Addressed by (owning region, slot).

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `ambushTileCount` | `int` | read-only | Ambush positions. |
| `borderTileCount` | `int` | read-only | Tiles bordering the neighbour. |
| `connectingRoad` | `Road?` | read-only | The road across this frontier. |
| `crossingCount` | `int` | read-only | Passable border tiles. |
| `deepTileCount` | `int` | read-only | Defend-deep tiles. |
| `defenceTileCount` | `int` | read-only | Optimal defence positions. |
| `generation` | `int` | read-only | The slot's reuse counter; 0 for the id-addressed types. Together with index it is the reference's whole identity, and it is what makes a stale reference detectable after the slot is handed to a different object. |
| `index` | `int` | read-only | The object's slot in its verification table. For the id-addressed types (Faction, Region) this is the id itself. |
| `isBlocked` | `bool` | read/write | Whether the region-level pathfinder may cross. The one writable field here. |
| `moveCost` | `float` | read-only | Movement points between the two settlements. |
| `region` | `Region?` | read-only | The region on the other side. |
| `regionId` | `int` | read-only | The region on the other side, by id. |
| `tradeValue` | `int` | read-only | Income from trading across here. |
| `valid` | `bool` | read-only | True while the object this reference names is still alive. Every other member of a dead reference reads null; reading one is never an error. |

## Methods

### ambushTile

```
NeighbourRegion.ambushTile(index: int) -> Tile?
```

An ambush position by index.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` |  |

**Returns** `Tile?`

### borderTile

```
NeighbourRegion.borderTile(index: int) -> Tile?
```

A border tile by index.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` |  |

**Returns** `Tile?`

### crossing

```
NeighbourRegion.crossing(index: int) -> Tile?
```

A passable border tile by index.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` |  |

**Returns** `Tile?`

### deepTile

```
NeighbourRegion.deepTile(index: int) -> Tile?
```

A defend-deep tile by index.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` |  |

**Returns** `Tile?`

### defenceTile

```
NeighbourRegion.defenceTile(index: int) -> Tile?
```

A defence position by index.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` |  |

**Returns** `Tile?`

### isValid

```
NeighbourRegion.isValid() -> bool
```

The `valid` property, for callers who prefer a call.

**Returns** `bool` — True while the object is still alive.

