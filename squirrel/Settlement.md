# Settlement

*Squirrel (house API) · type*

A settlement - a city, a town or a castle. Held as a generation-counted handle, so a reference to one that has since been razed reads as null.

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `aiProductionController` | `RegionProductionAi?` | read-only | The AI's production slot for this settlement's region, under its owner. Read-only: the slot is addressed by (faction, region), not held as a pointer. |
| `army` | `Army?` | read-only | The garrison stack. Immutable - moving a stack is the army surface's job. |
| `bannerX` | `float` | read/write | Cosmetic strat position, x. |
| `bannerY` | `float` | read/write | Cosmetic strat position, y. |
| `bannerZ` | `float` | read/write | Cosmetic strat position, height. |
| `baseFertility` | `int` | read/write | The region's base farming rating as this settlement sees it. Recomputed at the start of a round. |
| `buildingCount` | `int` | read-only | How many buildings the settlement has. |
| `characterCount` | `int` | read-only | How many characters are inside, majors included. |
| `constructionQueueCount` | `int` | read-only | How many items are in the construction queue. |
| `displayName` | `string` | read/write | The name shown to the player. |
| `fortificationLevel` | `int` | read-only | The current wall tier. |
| `foundingConversionRate` | `float` | read/write | Conversion rate towards the founding faith. Medieval II only. |
| `gatesOpen` | `bool` | read/write | Whether the gates are open for the next battle. |
| `generation` | `int` | read-only | The slot's reuse counter; 0 for the id-addressed types. Together with index it is the reference's whole identity, and it is what makes a stale reference detectable after the slot is handed to a different object. |
| `governor` | `Character?` | read/write | The governing character. Writing appoints; writing null makes the current one leave the post. |
| `governorYearsInPost` | `int` | read/write | Consecutive years the governor has held the post. |
| `harvestSuccess` | `int` | read-only | Last turn's harvest status. Medieval II only. |
| `hasPort` | `bool` | read-only | Whether it has a port. |
| `holdoutTurns` | `int` | read-only | How many more turns it can resist. Computed on demand, so read-only. |
| `index` | `int` | read-only | The object's slot in its verification table. For the id-addressed types (Faction, Region) this is the id itself. |
| `isCapital` | `bool` | read/write | Whether this is the owner's capital. Writing true moves the capital here; writing false is refused. |
| `isCastle` | `bool` | read/write | Whether this is a castle. Writing runs the real city/castle conversion. Medieval II only. |
| `isMinorSettlement` | `bool` | read-only | Always false: a region holds exactly one settlement, so there are no minor settlements. |
| `lastGovernor` | `Character?` | read/write | Last year's governor. |
| `lastHordeFactionId` | `int` | read/write | Faction id of the last horde that resettled here. |
| `level` | `int` | read/write | 0 village .. 5 huge city. Writing upwards runs the real upgrade per tier; downwards is refused. |
| `name` | `string` | read/write | The internal descr_strat label. Writing renames it in place - everything that resolves the old name stops working, and it is logged loudly. |
| `owner` | `Faction` | read/write | The owning faction. Writing hands the settlement over through the real capture path, which evacuates the garrison and fires the capture triggers. |
| `ownerConversionRate` | `float` | read/write | Conversion rate towards the owner's faith. Medieval II only. |
| `plagueDeaths` | `int` | read/write | Civilians the plague has killed here. |
| `plagueTurns` | `int` | read/write | Turns the plague has been here. |
| `plagued` | `bool` | read/write | Whether the plague is here. Writing sets the state; it does not roll the spread. |
| `planFactionId` | `int` | read-only | The faction whose town plan and models this settlement wears. Immutable - only a culture conversion moves it. |
| `population` | `int` | read/write | The population. Writing clamps to the level minimum and posts the change to the faction score. |
| `populationAtSiegeStart` | `int` | read/write | The population when the siege began. |
| `port` | `Port?` | read/write | The settlement's port. Writing attaches it (null detaches); refused for a port another settlement already owns. |
| `portAdmiral` | `Character?` | read/write | The admiral commanding the settlement's navy. |
| `previousOwnerId` | `int` | read-only | Faction id of the previous owner. |
| `provokedRebellion` | `bool` | read-only | ⚠ Always false - nothing marks a provoked revolt apart from a natural one. |
| `publicHealth` | `int` | read-only | Not a separate value any more; reads 100. Health is a public-order and growth pip, computed from buildings. |
| `publicOrderLastTurn` | `int` | read-only | Last turn's public order. A snapshot. |
| `readyToSurrender` | `bool` | read/write | Whether it will give up if the siege continues. |
| `rebelFactionChance` | `int` | read/write | The settlement's rebelliousness. |
| `recruitCapabilityCount` | `int` | read-only | How many pooled-unit recruitment capabilities are active here. Medieval II only. |
| `recruitPoolCount` | `int` | read-only | How many pooled-unit entries are banked here. Medieval II only. |
| `recruitPoolFrozen` | `bool` | read/write | Stops the recruitment pools replenishing. Medieval II only. |
| `recruitmentQueueCount` | `int` | read-only | How many items are in the recruitment queue. |
| `regionId` | `int` | read-only | The region this settlement sits in. Immutable. |
| `resourceCount` | `int` | read-only | How many trade resources the settlement collects. |
| `salliedOut` | `bool` | read/write | Whether the garrison has already sallied this turn. |
| `scriptRebel` | `int` | read/write | Non-zero schedules a scripted rebellion. Clearing it is refused - it is a one-shot request the engine consumes. |
| `siegeCasualties` | `int` | read/write | Civilians lost to the current siege. |
| `siegeCount` | `int` | read-only | How many armies are besieging this settlement. |
| `siegeDuration` | `int` | read/write | Turns the current siege has lasted. |
| `spentOnConstruction` | `int` | read-only | Denarii spent on construction so far this turn. |
| `spentOnRecruitment` | `int` | read-only | Denarii spent on recruitment so far this turn. |
| `spentOnTraining` | `int` | read-only | Denarii spent on training so far this turn. |
| `subFactionId` | `int` | read-only | The descr_rebel_factions index this settlement revolts to, or -1 when it has none. |
| `takenByCrusade` | `Crusade?` | read-only | The crusade that took this settlement, or null. A settlement taken by a jihad reads null. Medieval II only, and read-only: the residence registers itself as a listener on capture and unregisters when the crusade ends. |
| `taxLevel` | `int` | read/write | 0 low, 1 normal, 2 high, 3 extortionate. Writing re-runs the mechanics. |
| `tileX` | `int` | read-only | The settlement's strat-map tile x. Immutable at runtime. |
| `tileY` | `int` | read-only | The settlement's strat-map tile y. |
| `tradeBlocked` | `bool` | read/write | Whether trade income is blocked. |
| `tradedFromId` | `int` | read/write | Faction id this settlement was traded from, or -1 when taken by force. |
| `turmoil` | `int` | read/write | Extra turns of unrest - the add_settlement_turmoil counter. Medieval II only. |
| `turnsOwned` | `int` | read/write | Turns the current owner has held it. |
| `turnsSinceRebellion` | `int` | read/write | Turns since this settlement last revolted. |
| `valid` | `bool` | read-only | True while the object this reference names is still alive. Every other member of a dead reference reads null; reading one is never an error. |
| `yearFounded` | `int` | read/write | The year it was founded. |

## Methods

### agentCapability

```
Settlement.agentCapability(agentType: int) -> table?
```

The recruitment capability for one agent type as {value, bonus}.

| Parameter | Type | Description |
| --- | --- | --- |
| `agentType` | `int` |  |

**Returns** `table?`

### agentLimit

```
Settlement.agentLimit(agentType: int) -> table?
```

The agent LIMIT capability for one agent type - the real limit, not the recruitment capability. Medieval II only.

| Parameter | Type | Description |
| --- | --- | --- |
| `agentType` | `int` |  |

**Returns** `table?`

### agentsInQueue

```
Settlement.agentsInQueue(agentType: int) -> int
```

How many agents of one type are in the recruitment queue. Counted from the queue, so it cannot drift from it.

| Parameter | Type | Description |
| --- | --- | --- |
| `agentType` | `int` | 0 spy, 1 assassin, 2 diplomat, 3 admiral, 4 merchant, 5 priest. |

**Returns** `int`

### building

```
Settlement.building(index: int) -> Building?
```

A building by index, 0-based.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` | 0 .. buildingCount-1. |

**Returns** `Building?`

### buildingOfChain

```
Settlement.buildingOfChain(chainName: string) -> Building?
```

The settlement's building of a chain, or null.

| Parameter | Type | Description |
| --- | --- | --- |
| `chainName` | `string` | e.g. "hinterland_roads". |

**Returns** `Building?`

### canConstruct

```
Settlement.canConstruct(buildingType: BuildingType, level: int) -> bool
```

Whether this settlement satisfies a building level's build guard - the condition block, not affordability.

| Parameter | Type | Description |
| --- | --- | --- |
| `buildingType` | `BuildingType` |  |
| `level` | `int` |  |

**Returns** `bool`

### capability

```
Settlement.capability(capabilityType: int) -> table?
```

One of the settlement's capability values as {value, bonus}.

| Parameter | Type | Description |
| --- | --- | --- |
| `capabilityType` | `int` |  |

**Returns** `table?`

### changeOwner

```
Settlement.changeOwner(faction: Faction, convertGarrison: bool) -> bool
```

Hand the settlement to another faction.

| Parameter | Type | Description |
| --- | --- | --- |
| `faction` | `Faction` |  |
| `convertGarrison` | `bool` | accepted; the garrison is evacuated either way. |

**Returns** `bool`

### character

```
Settlement.character(index: int) -> Character?
```

A character inside the settlement, 0-based.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` | 0 .. characterCount-1. |

**Returns** `Character?`

### constructionOption

```
Settlement.constructionOption(index: int) -> table?
```

One available construction item as a table, 0-based.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` | 0 .. constructionOptions().count-1. |

**Returns** `table?`

### constructionOptions

```
Settlement.constructionOptions() -> table?
```

A summary of what could be started right now: count, totalCost, totalTime.

**Returns** `table?`

### createBuilding

```
Settlement.createBuilding(levelName: string) -> Building?
```

Create a building at an export_descr_buildings level, complete, right now. Refused when the settlement already has one of that chain.

| Parameter | Type | Description |
| --- | --- | --- |
| `levelName` | `string` |  |

**Returns** `Building?`

### createGarrisonArmy

```
Settlement.createGarrisonArmy() -> Army?
```

Create the garrison stack for an empty settlement, or hand back the existing one.

**Returns** `Army?`

### createPort

```
Settlement.createPort(x: int, y: int, recalculate: bool) -> bool
```

Give the settlement a port. The coordinates are accepted and ignored - the engine picks the coastal tile from the settlement's own region.

| Parameter | Type | Description |
| --- | --- | --- |
| `x` | `int` | ignored. |
| `y` | `int` | ignored. |
| `recalculate` | `bool` | re-run the settlement's economy afterwards. |

**Returns** `bool`

### destroyBuilding

```
Settlement.destroyBuilding(chainName: string, refundMoney: bool) -> bool
```

Destroy the settlement's building of a chain.

| Parameter | Type | Description |
| --- | --- | --- |
| `chainName` | `string` |  |
| `refundMoney` | `bool` |  |

**Returns** `bool`

### guildStanding

```
Settlement.guildStanding(guildId: int) -> int
```

Standing points with one guild. Medieval II only.

| Parameter | Type | Description |
| --- | --- | --- |
| `guildId` | `int` |  |

**Returns** `int`

### hasBuildingLevel

```
Settlement.hasBuildingLevel(levelName: string, exact: bool) -> bool
```

Whether the settlement has a building at (or above) a named level.

| Parameter | Type | Description |
| --- | --- | --- |
| `levelName` | `string` |  |
| `exact` | `bool` | true = exactly that level. |

**Returns** `bool`

### isValid

```
Settlement.isValid() -> bool
```

The `valid` property, for callers who prefer a call.

**Returns** `bool` — True while the object is still alive.

### queueConstructionOption

```
Settlement.queueConstructionOption(index: int) -> bool
```

Put an available construction item in the queue and pay for it.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` |  |

**Returns** `bool`

### queueRecruitmentOption

```
Settlement.queueRecruitmentOption(index: int) -> bool
```

Put an available recruitment item in the queue and pay for it.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` |  |

**Returns** `bool`

### queuedConstruction

```
Settlement.queuedConstruction(index: int) -> table?
```

An item in the construction queue as a table, 0-based.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` | 0 .. constructionQueueCount-1. |

**Returns** `table?`

### queuedRecruitment

```
Settlement.queuedRecruitment(index: int) -> table?
```

An item in the recruitment queue as a table, 0-based.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` | 0 .. recruitmentQueueCount-1. |

**Returns** `table?`

### recruitCapability

```
Settlement.recruitCapability(index: int) -> table?
```

One pooled-unit recruitment capability - the recruit_pool line - as a table. Medieval II only.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` |  |

**Returns** `table?`

### recruitPool

```
Settlement.recruitPool(index: int) -> table?
```

One banked pool entry as a table. Medieval II only.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` | 0 .. recruitPoolCount-1. |

**Returns** `table?`

### recruitmentOption

```
Settlement.recruitmentOption(index: int) -> table?
```

One available recruitment item as a table, 0-based.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` |  |

**Returns** `table?`

### recruitmentOptions

```
Settlement.recruitmentOptions() -> table?
```

A summary of what could be recruited right now.

**Returns** `table?`

### religion

```
Settlement.religion(religionId: int) -> float?
```

The share of the population following one religion, 0.0 to 1.0. Medieval II reads the region's histogram; Rome reads the settlement's belief profile.

| Parameter | Type | Description |
| --- | --- | --- |
| `religionId` | `int` |  |

**Returns** `float?`

### resource

```
Settlement.resource(index: int) -> MapResource?
```

A trade resource by index, 0-based.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` | 0 .. resourceCount-1. |

**Returns** `MapResource?` — null when out of range.

### setConstructionOption

```
Settlement.setConstructionOption(index: int, field: int, value: int) -> bool
```

The same, on an item in the available-options list. A write here is carried into the queue by a later queueConstructionOption on the same index - the snapshot entry is copied as it stands.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` |  |
| `field` | `int` | a ConstructionItemField value. |
| `value` | `int` |  |

**Returns** `bool`

### setGuildStanding

```
Settlement.setGuildStanding(guildId: int, standing: int) -> bool
```

Set (not add) standing with one guild.

| Parameter | Type | Description |
| --- | --- | --- |
| `guildId` | `int` |  |
| `standing` | `int` |  |

**Returns** `bool`

### setQueuedConstruction

```
Settlement.setQueuedConstruction(index: int, field: int, value: int) -> bool
```

Write one field of a queued construction item. Only 9 (percentBuilt) and 10 (frozen) are performed; every other field is a logged functional refusal, because the item's cost, level and references are set together when it is created.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` | 0 .. constructionQueueCount-1. |
| `field` | `int` | a ConstructionItemField value. |
| `value` | `int` |  |

**Returns** `bool` — whether the write happened.

### setQueuedRecruitment

```
Settlement.setQueuedRecruitment(index: int, field: int, value: int) -> bool
```

Write one field of a queued recruitment item. Only 5 (experience), 6 (armourUpgrade), 7 (weaponUpgrade) and 14 (frozen) are performed; the rest are logged functional refusals, because the item's union and its type tag are set together with the cost and the people count.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` | 0 .. recruitmentQueueCount-1. |
| `field` | `int` | a RecruitmentItemField value. |
| `value` | `int` |  |

**Returns** `bool` — whether the write happened.

### setRecruitPool

```
Settlement.setRecruitPool(unitTypeIndex: int, available: float) -> bool
```

Set a pooled unit's banked amount. Keyed by unit-db index, not by pool slot - the slot list compacts whenever a pool empties. Medieval II only.

| Parameter | Type | Description |
| --- | --- | --- |
| `unitTypeIndex` | `int` |  |
| `available` | `float` |  |

**Returns** `bool`

### setRecruitmentOption

```
Settlement.setRecruitmentOption(index: int, field: int, value: int) -> bool
```

The same, on an item in the available-options list. This is how a script recruits a unit at a different experience or upgrade level: write the option, then queueRecruitmentOption the same index.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` |  |
| `field` | `int` | a RecruitmentItemField value. |
| `value` | `int` |  |

**Returns** `bool`

### setReligion

```
Settlement.setReligion(religionId: int, value: float) -> bool
```

Set one religion's share and rescale the rest so the histogram still sums to 1. Medieval II only.

| Parameter | Type | Description |
| --- | --- | --- |
| `religionId` | `int` |  |
| `value` | `float` | 0.0 to 1.0. |

**Returns** `bool`

### siege

```
Settlement.siege(index: int) -> Army?
```

A besieging stack by index, 0-based. The siege's own numbers live on the army - see Army.siegeTurns and friends.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` | 0 .. siegeCount-1. |

**Returns** `Army?` — null when out of range.

### stats

```
Settlement.stats() -> table?
```

This turn's growth, order and money breakdown as a table of 51 numbers. A snapshot - writing into the table changes nothing.

**Returns** `table?`

### statsLastTurn

```
Settlement.statsLastTurn() -> table?
```

The same numbers as they were last turn.

**Returns** `table?`

### upgrade

```
Settlement.upgrade() -> bool
```

Upgrade one level through the real path.

**Returns** `bool`

