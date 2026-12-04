# Campaign

*Squirrel (house API) · type*

The campaign - the singleton the whole strategy game hangs off. There is exactly one and it exists for the whole process, so this reference never goes stale; `isOpen` is the honest "is a campaign running" test.

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `brigandSpawnValue` | `float` | read-only | Brigand spawn rate - LOWER spawns more. |
| `college` | `CollegeOfCardinals?` | read-only | The College of Cardinals. Medieval II only, and null even there until a campaign with a papal faction has opened. |
| `constantinopleSettlement` | `Settlement?` | read/write | The settlement the engine treats as Constantinople. |
| `crusade` | `Crusade?` | read-only | The campaign's crusade slot. There is exactly one and it always exists - a crusade that is not running has no target. Medieval II only. |
| `currentFaction` | `Faction?` | read-only | The faction whose turn it is. Read-only: the turn faction, its slot index and the turn bookkeeping only move together. |
| `daysInBattle` | `int` | read/write | Days elapsed in the current battle. Total battle time is daysInBattle*24 + timeInBattle. Writing it regenerates the sun and moon positions. |
| `endSeason` | `int` | read/write | The season the campaign ends. |
| `endYear` | `float` | read/write | The year the campaign ends. |
| `factionCount` | `int` | read-only | How many factions are in the turn order. |
| `factionIdLimit` | `int` | read-only | One past the largest legal faction id. NOT the same as factionCount - ids are a fixed space, the turn order shrinks as factions die. |
| `factionTurnIndex` | `int` | read-only | The turn-order slot of the faction whose turn it is, or -1 between games. |
| `fogOfWar` | `bool` | read/write | Whether fog of war is on. |
| `followMovement` | `bool` | read/write | Whether the camera follows character movement on AI turns. |
| `fortCount` | `int` | read-only | How many forts stand on the map. |
| `freeUpkeepForts` | `int` | read-only | How many units get free upkeep in a fort. |
| `generation` | `int` | read-only | The slot's reuse counter; 0 for the id-addressed types. Together with index it is the reference's whole identity, and it is what makes a stale reference detectable after the slot is handed to a different object. |
| `humanFactionCount` | `int` | read-only | How many factions a human controls. |
| `index` | `int` | read-only | The object's slot in its verification table. For the id-addressed types (Faction, Region) this is the id itself. |
| `isOpen` | `bool` | read-only | Whether a world is actually open. |
| `isPaused` | `bool` | read/write | Whether the strategy map is paused. Context-sensitive: inside a battle this is the battle's pause. |
| `jihad` | `Jihad?` | read-only | The campaign's jihad slot. Medieval II only. |
| `marianReformsActive` | `bool` | read/write | Whether the Marian reforms have happened. Writing true triggers them; they cannot be un-triggered. |
| `marianReformsDisabled` | `bool` | read-only | Whether the Marian reforms are disabled for this campaign. descr_strat state. |
| `mercPoolCount` | `int` | read-only | How many mercenary pools descr_mercenaries defined. There is no pool reference type yet. |
| `millisecondCount` | `int` | read-only | Strategy-map game time at the last AI tick, in milliseconds. |
| `nightBattlesEnabled` | `bool` | read-only | Whether night battles are available. |
| `papalFaction` | `Faction?` | read/write | The papal faction. Medieval II only; null in Rome. |
| `parsingType` | `int` | read-only | What opened this world: 0 nothing, 1 a save, 2 a campaign, 3 a custom battle. |
| `path` | `string` | read-only | The descr_strat this world was opened from. |
| `pirateSpawnValue` | `float` | read-only | Pirate spawn rate - LOWER spawns more. |
| `portCount` | `int` | read-only | How many port buildings stand on the map. There is no port reference type yet, so they cannot be indexed. |
| `rebellingCharactersActive` | `bool` | read/write | Whether characters can rebel. Writing true switches the feature on for good. |
| `restrictAutoResolve` | `int` | read/write | Non-zero greys out autoresolve in the pre-battle scroll. Medieval II only. |
| `roadCount` | `int` | read-only | How many roads the road manager holds. There is no road reference type yet. |
| `romeSettlement` | `Settlement?` | read/write | The settlement the engine treats as Rome. |
| `saveEnabled` | `int` | read/write | Non-zero allows saving. Medieval II only; reads 1 in Rome. |
| `season` | `int` | read/write | The current season: 0 winter, 1 spring, 2 summer, 3 autumn. ⚠ Four seasons, and a campaign may run any number of turns per year - retail Medieval II had two, so a script written against the two-season numbering has to be re-read. |
| `secondCount` | `float` | read-only | The same clock in seconds. |
| `settlementCount` | `int` | read-only | How many settlements exist in the campaign. |
| `slaveFaction` | `Faction?` | read-only | The rebel faction every unowned settlement, brigand and pirate belongs to. |
| `slaveFactionId` | `int` | read-only | The rebel faction's id, or -1 when the campaign has none. Read-only: repointing it orphans everything that was created as a slave. |
| `speedUp` | `bool` | read/write | The sticky campaign speed-up - it accelerates a drawn campaign rather than skipping it. |
| `startSeason` | `int` | read/write | The season the campaign started. |
| `startYear` | `float` | read/write | The year the campaign started. |
| `tickCount` | `int` | read-only | Strategy-map AI ticks processed so far. |
| `timeInBattle` | `float` | read/write | Hours into the current battle day, 0-24. |
| `timeOfDay` | `float` | read-only | The battle's start hour, which is what the weather period and the lighting environment were resolved from. |
| `timescale` | `float` | read-only | Years per turn, from descr_strat. Medieval II only; 0 in Rome. |
| `turnNumber` | `int` | read-only | How many turns the campaign has taken. Read-only: the turn counter and the calendar advance together. Move the date instead. |
| `valid` | `bool` | read-only | True while the object this reference names is still alive. Every other member of a dead reference reads null; reading one is never an error. |
| `watchtowerCount` | `int` | read-only | How many watchtowers stand on the map. There is no watchtower reference type yet, so they cannot be indexed. |
| `weather` | `Weather?` | read-only | The live weather block. |
| `windSpeed` | `float` | read-only | Current wind speed. Re-interpolated from the weather keyframer every frame. |
| `winnerFactionId` | `int` | read/write | The faction id that won, or the invalid-faction value. Writing it RECORDS a winner; it does not end the campaign. Medieval II only. |
| `year` | `float` | read/write | The current year. Writing it moves the calendar and NOT the turn counter. |

## Methods

### battleDifficultyOf

```
Campaign.battleDifficultyOf(factionId: int) -> int?
```

A faction's battle difficulty. No setter: it is fixed at campaign start and the battle rules read it the moment a battle begins.

| Parameter | Type | Description |
| --- | --- | --- |
| `factionId` | `int` |  |

**Returns** `int?` — null for an out-of-range id.

### campaignDifficultyOf

```
Campaign.campaignDifficultyOf(factionId: int) -> int?
```

A faction's campaign difficulty.

| Parameter | Type | Description |
| --- | --- | --- |
| `factionId` | `int` |  |

**Returns** `int?` — null for an out-of-range id.

### checkStance

```
Campaign.checkStance(relation: int, first: Faction, second: Faction) -> bool
```

Test one diplomatic relation between two factions.

| Parameter | Type | Description |
| --- | --- | --- |
| `relation` | `int` | a DiplomaticRelation value. |
| `first` | `Faction` |  |
| `second` | `Faction` |  |

**Returns** `bool`

### diplomacyWith

```
Campaign.diplomacyWith(firstFactionId: int, secondFactionId: int) -> FactionDiplomacy?
```

What one faction thinks of another. Directed: the engine keeps both halves separately.

| Parameter | Type | Description |
| --- | --- | --- |
| `firstFactionId` | `int` | whose opinion. |
| `secondFactionId` | `int` | about whom. |

**Returns** `FactionDiplomacy?` — null when either id is out of range.

### factionById

```
Campaign.factionById(factionId: int) -> Faction?
```

A faction by id.

| Parameter | Type | Description |
| --- | --- | --- |
| `factionId` | `int` |  |

**Returns** `Faction?` — null for an out-of-range id or a slot this campaign never filled.

### factionByName

```
Campaign.factionByName(name: string) -> Faction?
```

A faction by internal name.

| Parameter | Type | Description |
| --- | --- | --- |
| `name` | `string` | e.g. "england". |

**Returns** `Faction?` — null for an unknown name.

### factionByOrder

```
Campaign.factionByOrder(index: int) -> Faction?
```

A faction by turn-order index, 0-based. The right way to walk every faction on the map.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` | 0 .. factionCount-1. |

**Returns** `Faction?` — null when out of range.

### findAncillaryHolder

```
Campaign.findAncillaryHolder(ancillaryName: string) -> CharacterRecord?
```

The first character record anywhere in the campaign holding a named ancillary, including off-map, retired and dead holders.

| Parameter | Type | Description |
| --- | --- | --- |
| `ancillaryName` | `string` |  |

**Returns** `CharacterRecord?`

### findCharacterByLabel

```
Campaign.findCharacterByLabel(label: string) -> CharacterRecord?
```

Find a character record anywhere in the campaign by script label, including in dead factions. Rome's records carry no labels, so it always reads null there.

| Parameter | Type | Description |
| --- | --- | --- |
| `label` | `string` |  |

**Returns** `CharacterRecord?`

### fireDisaster

```
Campaign.fireDisaster(name: string, eventType: string, x: int, y: int, scale: int, movie: string) -> bool
```

Fire a disaster immediately at a tile.

| Parameter | Type | Description |
| --- | --- | --- |
| `name` | `string` | the specific event inside the category; "" for the category. |
| `eventType` | `string` | earthquake, flood, horde, storm, volcano, dustbowl, locusts, famine, plague, riot or fire. |
| `x` | `int` |  |
| `y` | `int` |  |
| `scale` | `int` | optional; 1 or more, the engine default is 4. |
| `movie` | `string` | optional. Medieval II only. |

**Returns** `bool` — false for an unknown type or an off-map tile.

### fort

```
Campaign.fort(index: int) -> Fort?
```

A fort by index, 0-based.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` | 0 .. fortCount-1. |

**Returns** `Fort?` — null when out of range.

### isExistingFaction

```
Campaign.isExistingFaction(factionId: int) -> bool
```

Whether this faction id is present in the campaign at all.

| Parameter | Type | Description |
| --- | --- | --- |
| `factionId` | `int` |  |

**Returns** `bool`

### isPlayableFaction

```
Campaign.isPlayableFaction(factionId: int) -> bool
```

Whether a human is allowed to pick this faction id.

| Parameter | Type | Description |
| --- | --- | --- |
| `factionId` | `int` |  |

**Returns** `bool`

### isPlayerFaction

```
Campaign.isPlayerFaction(factionId: int) -> bool
```

Whether a human currently controls this faction id.

| Parameter | Type | Description |
| --- | --- | --- |
| `factionId` | `int` |  |

**Returns** `bool`

### isValid

```
Campaign.isValid() -> bool
```

The `valid` property, for callers who prefer a call.

**Returns** `bool` — True while the object is still alive.

### marriageCount

```
Campaign.marriageCount(firstFactionId: int, secondFactionId: int) -> int
```

How many inter-faction marriages the two factions have made. Medieval II only; 0 in Rome.

| Parameter | Type | Description |
| --- | --- | --- |
| `firstFactionId` | `int` |  |
| `secondFactionId` | `int` |  |

**Returns** `int`

### mercPool

```
Campaign.mercPool(index: int) -> MercenaryPool?
```

A mercenary pool by index, 0-based.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` | 0 .. mercPoolCount-1. |

**Returns** `MercenaryPool?` — null when out of range.

### mercPoolByName

```
Campaign.mercPoolByName(name: string) -> MercenaryPool?
```

A mercenary pool by its descr_mercenaries name.

| Parameter | Type | Description |
| --- | --- | --- |
| `name` | `string` |  |

**Returns** `MercenaryPool?` — null for an unknown name.

### playerFaction

```
Campaign.playerFaction(index: int) -> Faction?
```

A human-controlled faction by index, 0-based.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` | 0 .. humanFactionCount-1. |

**Returns** `Faction?` — null when out of range.

### port

```
Campaign.port(index: int) -> Port?
```

A port building by index, 0-based.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` | 0 .. portCount-1. |

**Returns** `Port?` — null when out of range.

### raiseEvent

```
Campaign.raiseEvent(name: string, title: string, body: string, isChoice: bool, x: int, y: int, factionIds: array) -> bool
```

Raise an event message with a title and body you supply. `name` is the event PICTURE and the counter key, not a historic_events.txt entry.

| Parameter | Type | Description |
| --- | --- | --- |
| `name` | `string` | picture name; also the counter that is bumped. |
| `title` | `string` |  |
| `body` | `string` |  |
| `isChoice` | `bool` | optional; adds accept/decline buttons that bump <name>_accepted / _declined. Medieval II only. |
| `x` | `int` | optional, -1 for no map position. Medieval II only. |
| `y` | `int` | optional. Medieval II only. |
| `factionIds` | `array` | optional list of faction ids; everybody when omitted. Medieval II only. |

**Returns** `bool` — false when both title and body are empty.

### road

```
Campaign.road(index: int) -> Road?
```

A road by index, 0-based.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` | 0 .. roadCount-1. |

**Returns** `Road?` — null when out of range.

### setCampaignDifficultyOf

```
Campaign.setCampaignDifficultyOf(factionId: int, difficulty: int) -> bool
```

Set a faction's campaign difficulty.

| Parameter | Type | Description |
| --- | --- | --- |
| `factionId` | `int` |  |
| `difficulty` | `int` | a DIFFICULTY value. |

**Returns** `bool` — false for an out-of-range id or difficulty.

### setStance

```
Campaign.setStance(relation: int, first: Faction, second: Faction) -> bool
```

Set one diplomatic relation. ⚠ `trade` TOGGLES rather than sets, so calling it twice puts you back where you started. Asking for the stance the two are already at is a no-op success.

| Parameter | Type | Description |
| --- | --- | --- |
| `relation` | `int` | a DiplomaticRelation value. |
| `first` | `Faction` |  |
| `second` | `Faction` |  |

**Returns** `bool` — false when the engine refused - war can be blocked by an alliance.

### settlement

```
Campaign.settlement(index: int) -> Settlement?
```

A settlement by index, 0-based.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` | 0 .. settlementCount-1. |

**Returns** `Settlement?` — null when out of range.

### settlementByName

```
Campaign.settlementByName(name: string) -> Settlement?
```

A settlement by its INTERNAL name - the descr_strat token, not the renamable display name.

| Parameter | Type | Description |
| --- | --- | --- |
| `name` | `string` |  |

**Returns** `Settlement?` — null for an unknown name.

### unitSize

```
Campaign.unitSize() -> int
```

The unit-size preference: 0 small, 1 normal, 2 large, 3 huge. A process preference, not campaign state.

**Returns** `int`

### watchtower

```
Campaign.watchtower(index: int) -> Watchtower?
```

A watchtower by index, 0-based.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` | 0 .. watchtowerCount-1. |

**Returns** `Watchtower?` — null when out of range.

