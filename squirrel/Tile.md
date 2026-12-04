# Tile

*Squirrel (house API) · type*

One tile of the strategy map. Addressed by its coordinates, so it never goes stale - `valid` means "this coordinate is on the current map".

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `character` | `Character?` | read-only | The first character standing here. |
| `characterCount` | `int` | read-only | How many characters are standing here. |
| `choke` | `int` | read-only | Choke value; negative is a dead end. |
| `climate` | `int` | read-only | The climate index. |
| `devastationLevel` | `int` | read-only | 0 ok, 1-3 despoiled, 4 pillaged. |
| `earthquakeLevel` | `int` | read-only | Non-zero during an earthquake. |
| `factionId` | `int` | read-only | Which faction's influence covers the tile. |
| `floodLevel` | `int` | read-only | Non-zero while flooded. |
| `fort` | `Fort?` | read-only | The fort. |
| `generation` | `int` | read-only | The slot's reuse counter; 0 for the id-addressed types. Together with index it is the reference's whole identity, and it is what makes a stale reference detectable after the slot is handed to a different object. |
| `groundType` | `int` | read-only | The strategic ground type index. |
| `hasArmy` | `bool` | read-only | An army. |
| `hasCliff` | `bool` | read-only | A cliff. |
| `hasCrossing` | `bool` | read-only | A river ford. |
| `hasDock` | `bool` | read-only | A port dock. |
| `hasFort` | `bool` | read-only | A fort. |
| `hasNavy` | `bool` | read-only | A navy. |
| `hasPort` | `bool` | read-only | A port's land section. |
| `hasRiver` | `bool` | read-only | A river, river source or ford. |
| `hasRiverSource` | `bool` | read-only | A river source. |
| `hasRoad` | `bool` | read-only | Any road. |
| `hasSeaCrossing` | `bool` | read-only | A sea ford. Medieval II only. |
| `hasSettlement` | `bool` | read-only | A settlement. |
| `hasVolcano` | `bool` | read-only | A volcano. |
| `hasWatchtower` | `bool` | read-only | A watchtower. |
| `heat` | `int` | read-only | The climate's heat value. |
| `index` | `int` | read-only | The object's slot in its verification table. For the id-addressed types (Faction, Region) this is the id itself. |
| `isBorder` | `bool` | read-only | A region border tile. |
| `isDeforested` | `bool` | read-only | Whether the forest has been cleared. |
| `isDevastated` | `bool` | read-only | Whether the devastation level is non-zero. |
| `isImpassable` | `bool` | read-only | Whether the ground type is impassable. |
| `isLand` | `bool` | read-only | Whether the tile is land. |
| `isLandCoast` | `bool` | read-only | Coast, land side. |
| `isScorched` | `bool` | read-only | Burned by a volcano or a fire. |
| `isSeaCoast` | `bool` | read-only | Coast, sea side. |
| `isTradeRoute` | `bool` | read-only | A natural trade route runs through. |
| `movementModifier` | `float` | read-only | The climate movement-point scalar for entering. |
| `port` | `Port?` | read-only | The port's land section. |
| `regionId` | `int` | read-only | Which region owns the tile. |
| `resource` | `MapResource?` | read-only | The map resource. |
| `road` | `Road?` | read-only | The road running through here. |
| `roadLevel` | `int` | read-only | 0 none, 1 dirt, 2 paved, 3 highway. |
| `settlement` | `Settlement?` | read-only | The settlement. |
| `stormLevel` | `int` | read-only | Non-zero while storming. |
| `terrainHeight` | `float` | read-only | Terrain height in metres. |
| `valid` | `bool` | read-only | True while the object this reference names is still alive. Every other member of a dead reference reads null; reading one is never an error. |
| `volcanoLevel` | `int` | read-only | Non-zero while erupting. |
| `watchtower` | `Watchtower?` | read-only | The watchtower. |
| `x` | `int` | read-only | Tile x. |
| `y` | `int` | read-only | Tile y. |

## Methods

### characterAt

```
Tile.characterAt(index: int) -> Character?
```

A character on this tile by index, 0-based.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` |  |

**Returns** `Character?`

### factionHasArmyNear

```
Tile.factionHasArmyNear(factionId: int) -> bool
```

Whether a faction has an army on or next to this tile. Medieval II only.

| Parameter | Type | Description |
| --- | --- | --- |
| `factionId` | `int` |  |

**Returns** `bool`

### factionHasCharacterOn

```
Tile.factionHasCharacterOn(factionId: int) -> bool
```

Whether a faction has a character on this tile. Medieval II only.

| Parameter | Type | Description |
| --- | --- | --- |
| `factionId` | `int` |  |

**Returns** `bool`

### isValid

```
Tile.isValid() -> bool
```

The `valid` property, for callers who prefer a call.

**Returns** `bool` — True while the object is still alive.

### setChoke

```
Tile.setChoke(value: int) -> bool
```

Set the choke value.

| Parameter | Type | Description |
| --- | --- | --- |
| `value` | `int` |  |

**Returns** `bool`

### setDeforested

```
Tile.setDeforested(value: bool) -> bool
```

Clear or restore the forest. Also kicks the pathfinder's cost cache.

| Parameter | Type | Description |
| --- | --- | --- |
| `value` | `bool` |  |

**Returns** `bool`

### setDevastationLevel

```
Tile.setDevastationLevel(level: int) -> bool
```

Set the devastation level, clamped to 7.

| Parameter | Type | Description |
| --- | --- | --- |
| `level` | `int` |  |

**Returns** `bool`

### setGroundType

```
Tile.setGroundType(groundType: int) -> bool
```

Set the ground type. Also kicks the pathfinder's per-tile cost cache.

| Parameter | Type | Description |
| --- | --- | --- |
| `groundType` | `int` |  |

**Returns** `bool`

### setMovementModifier

```
Tile.setMovementModifier(modifier: float) -> bool
```

Set the movement scalar. Also kicks the pathfinder's cost cache.

| Parameter | Type | Description |
| --- | --- | --- |
| `modifier` | `float` |  |

**Returns** `bool`

