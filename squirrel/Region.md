# Region

*Squirrel (house API) · type*

A region of the campaign map. Addressed by id; regions are created with the map and never destroyed.

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `armyCount` | `int` | read-only | Armies in the region. |
| `colourBlue` | `int` | read/write | The map_regions.tga blue channel, 0-255. |
| `colourGreen` | `int` | read/write | The map_regions.tga green channel, 0-255. |
| `colourRed` | `int` | read/write | The map_regions.tga red channel, 0-255. |
| `devastatedTileCount` | `int` | read-only | Devastated fertile tiles. |
| `displayName` | `string` | read/write | The province name shown to the player. Writing it sets the persisted override, so the rename survives a save. |
| `edgeOfMapTileCount` | `int` | read-only | Tiles truncated by the map edge. |
| `faction` | `Faction?` | read/write | Who owns the region. Writing it runs the real capture path - settlement, garrison, shroud and borders all move and the capture triggers fire. |
| `famineThreat` | `int` | read/write | 0 ok, 1 hungry, 2-4 famine levels. |
| `farmingLevel` | `int` | read/write | The region's farming level. |
| `fertileTileCount` | `int` | read-only | Farmable tiles. |
| `fortCount` | `int` | read-only | Forts in the region. |
| `generation` | `int` | read-only | The slot's reuse counter; 0 for the id-addressed types. Together with index it is the reference's whole identity, and it is what makes a stale reference detectable after the slot is handed to a different object. |
| `harvestSuccess` | `int` | read/write | 0 poor, 1 normal, 2 good, 3 excellent. |
| `id` | `int` | read-only | The region id. |
| `index` | `int` | read-only | The object's slot in its verification table. For the id-addressed types (Faction, Region) this is the id itself. |
| `internalRoad` | `Road?` | read-only | The region's internal road. |
| `isPeninsular` | `bool` | read-only | Whether the region is a peninsula. |
| `isSea` | `bool` | read-only | Whether this is a sea region. |
| `landMass` | `LandMass?` | read-only | The land mass. |
| `landingPointCount` | `int` | read-only | Invasion landing points. |
| `legionName` | `string` | read-only | The legion name label. |
| `loyaltyFactionId` | `int` | read-only | The faction the region reverts to. |
| `mercenaryPool` | `MercenaryPool?` | read/write | The mercenary pool recruiting works from here. Writing it repoints the region but does not add it to the pool's own list. |
| `name` | `string` | read-only | The internal name from descr_regions.txt. |
| `neighbourCount` | `int` | read-only | Land frontiers. |
| `patrolPointCount` | `int` | read-only | Coastal patrol waypoints. |
| `portEntranceX` | `int` | read-only | Where the region's port sits, x. |
| `portEntranceY` | `int` | read-only | Where the region's port sits, y. |
| `rebelDisplayName` | `string` | read/write | The rebel name shown to the player. |
| `rebelType` | `string` | read-only | The rebel faction that spawns here. |
| `resourceCount` | `int` | read-only | Map resources in the region. |
| `resourceTypeMask` | `int` | read-only | Bit N set when the region has resource type N. Only the first 32 fit - use hasResourceType past that. |
| `roadLevel` | `int` | read/write | 0 none, 1 dirt, 2 paved, 3 highway. Writing it re-stamps the road tiles. |
| `seaConnectedCount` | `int` | read-only | Regions reachable by sea. |
| `seaImportCount` | `int` | read-only | Regions sending trade fleets here. |
| `settlement` | `Settlement?` | read-only | The settlement in this region. |
| `settlementCount` | `int` | read-only | Settlements - one per region, so 0 or 1. |
| `settlementName` | `string` | read/write | The settlement's name. Writing it retitles the settlement standing here. |
| `settlementX` | `int` | read-only | Where the settlement stands, x. |
| `settlementY` | `int` | read-only | Where the settlement stands, y. |
| `tileCount` | `int` | read-only | Tiles the region covers. |
| `tradeValue` | `int` | read-only | The region's raw trade income. |
| `triumphValue` | `int` | read/write | What holding the region is worth. |
| `valid` | `bool` | read-only | True while the object this reference names is still alive. Every other member of a dead reference reads null; reading one is never an error. |
| `watchtowerCount` | `int` | read-only | Watchtowers in the region. |

## Methods

### army

```
Region.army(index: int) -> Army?
```

An army by index, 0-based.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` |  |

**Returns** `Army?`

### devastatedTile

```
Region.devastatedTile(index: int) -> Tile?
```

A devastated tile by index, 0-based.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` |  |

**Returns** `Tile?`

### edgeOfMapTile

```
Region.edgeOfMapTile(index: int) -> Tile?
```

A map-edge tile by index, 0-based.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` |  |

**Returns** `Tile?`

### enemySettlementsTo

```
Region.enemySettlementsTo(factionId: int) -> int
```

Settlements here hostile to a faction. One per region, so 0 or 1.

| Parameter | Type | Description |
| --- | --- | --- |
| `factionId` | `int` |  |

**Returns** `int`

### fertileTile

```
Region.fertileTile(index: int) -> Tile?
```

A farmable tile by index, 0-based.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` |  |

**Returns** `Tile?`

### fort

```
Region.fort(index: int) -> Fort?
```

A fort by index, 0-based.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` |  |

**Returns** `Fort?`

### hasFaction

```
Region.hasFaction(factionId: int) -> bool
```

Whether the settlement belongs to a faction.

| Parameter | Type | Description |
| --- | --- | --- |
| `factionId` | `int` |  |

**Returns** `bool`

### hasHiddenResource

```
Region.hasHiddenResource(name: string) -> bool
```

Whether a named hidden resource is here.

| Parameter | Type | Description |
| --- | --- | --- |
| `name` | `string` |  |

**Returns** `bool`

### hasResourceType

```
Region.hasResourceType(resourceType: int) -> bool
```

Whether a resource of this type is here.

| Parameter | Type | Description |
| --- | --- | --- |
| `resourceType` | `int` |  |

**Returns** `bool`

### hostileArmiesStrength

```
Region.hostileArmiesStrength(factionId: int) -> int
```

Total strength of armies here hostile to a faction.

| Parameter | Type | Description |
| --- | --- | --- |
| `factionId` | `int` |  |

**Returns** `int`

### isValid

```
Region.isValid() -> bool
```

The `valid` property, for callers who prefer a call.

**Returns** `bool` — True while the object is still alive.

### neighbour

```
Region.neighbour(index: int) -> NeighbourRegion?
```

A land frontier by index, 0-based.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` |  |

**Returns** `NeighbourRegion?`

### neutralSettlementsTo

```
Region.neutralSettlementsTo(factionId: int) -> int
```

Settlements here neither hostile nor allied to a faction.

| Parameter | Type | Description |
| --- | --- | --- |
| `factionId` | `int` |  |

**Returns** `int`

### patrolPoint

```
Region.patrolPoint(index: int) -> Tile?
```

A coastal patrol waypoint by index, 0-based.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` |  |

**Returns** `Tile?`

### religionHistory

```
Region.religionHistory(religionId: int, turnsAgo: int) -> float?
```

How much of a religion the region held N turns ago. 0 is the live figure. Medieval II only.

| Parameter | Type | Description |
| --- | --- | --- |
| `religionId` | `int` |  |
| `turnsAgo` | `int` | 0 to 19. |

**Returns** `float?`

### resource

```
Region.resource(index: int) -> MapResource?
```

A map resource by index, 0-based.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` |  |

**Returns** `MapResource?`

### resourcesValue

```
Region.resourcesValue() -> int
```

Summed trade value of every resource here.

**Returns** `int`

### seaConnected

```
Region.seaConnected(index: int) -> SeaConnectedRegion?
```

A sea frontier by index, 0-based.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` |  |

**Returns** `SeaConnectedRegion?`

### seaImport

```
Region.seaImport(index: int) -> SeaConnectedRegion?
```

A sea frontier sending trade here, by index.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` |  |

**Returns** `SeaConnectedRegion?`

### setHiddenResource

```
Region.setHiddenResource(name: string, enable: bool) -> bool
```

Turn a named hidden resource on or off. Not saved - rebuilt from descr_regions.

| Parameter | Type | Description |
| --- | --- | --- |
| `name` | `string` |  |
| `enable` | `bool` |  |

**Returns** `bool`

### settlementAt

```
Region.settlementAt(index: int) -> Settlement?
```

A settlement by index. One settlement per region, so index 0 is it.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` |  |

**Returns** `Settlement?`

### tileAt

```
Region.tileAt(index: int) -> Tile?
```

One of the region's tiles by index.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` |  |

**Returns** `Tile?`

### watchtower

```
Region.watchtower(index: int) -> Watchtower?
```

A watchtower by index, 0-based.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` |  |

**Returns** `Watchtower?`

