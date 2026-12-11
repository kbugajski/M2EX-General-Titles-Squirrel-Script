# Fort

*Squirrel (house API) · type*

A fort. Addressed by the tile it stands on - forts have no stable index.

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `army` | `Army?` | read/write | The garrison. |
| `characterCount` | `int` | read-only | Characters inside the fort. |
| `creatorCultureId` | `int` | read/write | Whose fort model is used. Writing it does what fort creation does: sets the culture, re-stamps the culture's fort description and pokes the aerial map for the fort's tile, so both renderers agree. |
| `creatorFactionId` | `int` | read/write | Who built the fort - read by the fort battle and the strat UI. This is NOT the owner; that is `owner`, and it is what the model is drawn for. |
| `displayName` | `string` | read-only | What the game calls this fort: the name it was given, or its region followed by the localised word Fort. Empty only if the fort has neither. |
| `fortificationLevel` | `int` | read/write | The fort's wall tier, -1 (none) to 4. Medieval II only. Read fresh wherever it is used: the battle's fortification plan, the siege holdout, the artillery breach test. |
| `fowVisible` | `bool` | read-only | Whether the map is drawing this fort right now - the same test the renderer uses. |
| `gatesOpen` | `bool` | read/write | Whether the gates stand open at battle start. |
| `generation` | `int` | read-only | The slot's reuse counter; 0 for the id-addressed types. Together with index it is the reference's whole identity, and it is what makes a stale reference detectable after the slot is handed to a different object. |
| `governor` | `Character?` | read-only | The garrison commander. |
| `holdoutTurns` | `int` | read-only | Turns the fort could resist: 3 with a garrison, 0 without. The level / fortification / piety calculation behind the name is gated on a settlement, which a fort is not. |
| `index` | `int` | read-only | The object's slot in its verification table. For the id-addressed types (Faction, Region) this is the id itself. |
| `isHovered` | `bool` | read-only | Whether the cursor is currently over this fort (placeholder). |
| `isSelected` | `bool` | read-only | Whether this fort is the player's currently-selected one (placeholder). |
| `owner` | `Faction?` | read/write | Who holds the fort. Writing it runs the full residence transfer. |
| `plagueTurns` | `int` | read/write | Turns the plague has left to run here. The same GARRISON_RESIDENCE clock Settlement.plagueTurns reads; negatives are refused. |
| `plagued` | `bool` | read/write | Whether the fort has the plague. Writing true infects it; writing false cures it the way the engine's own end-of-plague does, clearing the flag and plagueTurns together. |
| `readyToSurrender` | `bool` | read/write | Whether the garrison would surrender. The read is "no garrison OR this flag", and the flag is what you write - so setting it false does not stop an ungarrisoned fort reading as surrendering. |
| `rebelEntry` | `RebelFaction?` | read/write | The descr_rebel_factions entry a rebel-held fort carries - its localised name is the "(Brigands)" the map shows. Null when not rebel-held. |
| `regionId` | `int` | read-only | The region the fort is in. |
| `salliedOut` | `bool` | read/write | Whether the garrison already sallied this turn. |
| `siegeCount` | `int` | read-only | Armies besieging. |
| `siegeDuration` | `int` | read/write | How long the siege has run, in turns. A plain counter the end of round advances; negatives are refused. |
| `siegeTurnsRemaining` | `int` | read-only | Turns until the garrison surrenders - the counter the game prints, not a fresh recalculation. |
| `subFactionId` | `int` | read/write | The rebel sub-faction of the garrison. |
| `takenByCrusade` | `bool` | read-only | Taken by a crusade. Medieval II only. |
| `tradedFromId` | `int` | read/write | Faction id this fort was traded from, or -1 when it was not. An index past the last faction is refused. |
| `valid` | `bool` | read-only | True while the object this reference names is still alive. Every other member of a dead reference reads null; reading one is never an error. |
| `x` | `int` | read-only | The fort's tile x. |
| `y` | `int` | read-only | The fort's tile y. |

## Methods

### changeOwner

```
Fort.changeOwner(faction: Faction, convertGarrison: bool) -> bool
```

Hand the fort to another faction. The garrison always goes with it.

| Parameter | Type | Description |
| --- | --- | --- |
| `faction` | `Faction` |  |
| `convertGarrison` | `bool` | accepted and ignored. |

**Returns** `bool`

### characterAt

```
Fort.characterAt(index: int) -> Character?
```

A character inside, by index.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` |  |

**Returns** `Character?`

### infoVisibleTo

```
Fort.infoVisibleTo(faction: Faction, category: int) -> bool
```

Whether `faction` may see a category of this fort's info under the spying rules (owner sees all). `category` is an Enum.SpyInfo value - for a fort the ones that matter are numbers, experience, upgrades, stats, armyLoyalty and fatigue of its garrison.

| Parameter | Type | Description |
| --- | --- | --- |
| `faction` | `Faction` | the viewing faction. |
| `category` | `int` | An Enum.SpyInfo value. |

**Returns** `bool` — whether that category is visible to `faction`.

### isAllyTo

```
Fort.isAllyTo(factionId: int) -> bool
```

Whether the owner is allied to a faction.

| Parameter | Type | Description |
| --- | --- | --- |
| `factionId` | `int` |  |

**Returns** `bool`

### isEnemyTo

```
Fort.isEnemyTo(factionId: int) -> bool
```

Whether the owner is at war with a faction.

| Parameter | Type | Description |
| --- | --- | --- |
| `factionId` | `int` |  |

**Returns** `bool`

### isValid

```
Fort.isValid() -> bool
```

The `valid` property, for callers who prefer a call.

**Returns** `bool` — True while the object is still alive.

### moveTo

```
Fort.moveTo(x: int, y: int) -> bool
```

Move the fort to another tile, carrying the tile flags, the region's fort list, the fog of war, the area of influence and the aerial map. Refused when the fort has a garrison, is under siege or has characters inside - those are separate objects on the same tile and would not follow it. A `Fort` is keyed on the fort's TILE, so the one you are holding names the old tile after this returns.

| Parameter | Type | Description |
| --- | --- | --- |
| `x` | `int` |  |
| `y` | `int` |  |

**Returns** `bool` — false when the move was refused.

### select

```
Fort.select() -> bool
```

Select this fort on the strat map, as clicking it would - without the click path's hooks or voice-over. Only the player's own can be selected; anyone else's is refused.

**Returns** `bool` — True if it was selected.

### siege

```
Fort.siege(index: int) -> Army?
```

A besieging stack by index, 0-based. The siege's own numbers live on the army.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` | 0 .. siegeCount-1. |

**Returns** `Army?` — null when out of range.

### visitingAgents

```
Fort.visitingAgents(faction: Faction?) -> int
```

How many agents are sitting inside. Anyone who cannot command a land army counts, so generals and family members do not - this is the number the native HUD lights its agents tab from.

| Parameter | Type | Description |
| --- | --- | --- |
| `faction` | `Faction?` | null counts every faction's agents. |

**Returns** `int`

