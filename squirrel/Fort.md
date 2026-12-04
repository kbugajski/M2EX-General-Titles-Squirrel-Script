# Fort

*Squirrel (house API) · type*

A fort. Addressed by the tile it stands on - forts have no stable index.

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `army` | `Army?` | read/write | The garrison. |
| `characterCount` | `int` | read-only | Characters inside the fort. |
| `creatorCultureId` | `int` | read-only | Whose fort model is used. |
| `creatorFactionId` | `int` | read-only | Who built the fort. |
| `fortificationLevel` | `int` | read-only | The fort's wall tier. Medieval II only. |
| `gatesOpen` | `bool` | read/write | Whether the gates stand open at battle start. |
| `generation` | `int` | read-only | The slot's reuse counter; 0 for the id-addressed types. Together with index it is the reference's whole identity, and it is what makes a stale reference detectable after the slot is handed to a different object. |
| `governor` | `Character?` | read-only | The garrison commander. |
| `holdoutTurns` | `int` | read-only | Turns the fort could resist. |
| `index` | `int` | read-only | The object's slot in its verification table. For the id-addressed types (Faction, Region) this is the id itself. |
| `owner` | `Faction?` | read/write | Who holds the fort. Writing it runs the full residence transfer. |
| `plagued` | `bool` | read/write | Whether the fort has the plague. Writing true infects it; false is refused - there is no cure entry point. |
| `readyToSurrender` | `bool` | read-only | Whether the garrison would surrender. |
| `regionId` | `int` | read-only | The region the fort is in. |
| `salliedOut` | `bool` | read/write | Whether the garrison already sallied this turn. |
| `siegeCount` | `int` | read-only | Armies besieging. |
| `siegeDuration` | `int` | read-only | How long the siege has run. |
| `subFactionId` | `int` | read/write | The rebel sub-faction of the garrison. |
| `takenByCrusade` | `bool` | read-only | Taken by a crusade. Medieval II only. |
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

### siege

```
Fort.siege(index: int) -> Army?
```

A besieging stack by index, 0-based. The siege's own numbers live on the army.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` | 0 .. siegeCount-1. |

**Returns** `Army?` — null when out of range.

