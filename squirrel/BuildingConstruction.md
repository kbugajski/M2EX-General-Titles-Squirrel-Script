# BuildingConstruction

*Squirrel (house API) · type*

One entry in a settlement's construction queue, borrowed for the duration of the event that produced it (`payload.priorBuild`, `payload.advisedBuild`). Reads null afterwards - a queue entry has no identity to hold on to, so there is nothing to hand out that would still mean anything next turn.

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `building` | `Building?` | read-only | The building being upgraded, null for a new one. |
| `buildingType` | `BuildingType?` | read-only | The building type. |
| `chainName` | `string` | read-only | The building chain's name. |
| `constructionType` | `int` | read-only | A BUILDING_CONSTRUCTION_ITEM_TYPE value. |
| `cost` | `int` | read-only | Cost in denari. |
| `frozen` | `bool` | read/write | Whether construction is paused. Writable while the item is still queued. |
| `generation` | `int` | read-only | The slot's reuse counter; 0 for the id-addressed types. Together with index it is the reference's whole identity, and it is what makes a stale reference detectable after the slot is handed to a different object. |
| `index` | `int` | read-only | The object's slot in its verification table. For the id-addressed types (Faction, Region) this is the id itself. |
| `level` | `int` | read-only | The level being built. |
| `levelName` | `string` | read-only | The level's name. |
| `percentBuilt` | `int` | read/write | Progress, percent. Writable while the item is still queued. |
| `previousLevel` | `int` | read-only | The level before it. |
| `settlement` | `Settlement?` | read-only | The settlement. |
| `turnsPassed` | `int` | read-only | Turns spent so far. |
| `turnsRemaining` | `int` | read-only | Turns left. |
| `valid` | `bool` | read-only | True while the object this reference names is still alive. Every other member of a dead reference reads null; reading one is never an error. |

## Methods

### isValid

```
BuildingConstruction.isValid() -> bool
```

The `valid` property, for callers who prefer a call.

**Returns** `bool` — True while the object is still alive.

### queue

```
BuildingConstruction.queue() -> bool
```

Queue a copy of this item in its settlement.

**Returns** `bool` — false when the queue refused it or the view is stale.

