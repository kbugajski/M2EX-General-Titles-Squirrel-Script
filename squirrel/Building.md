# Building

*Squirrel (house API) · type*

One constructed building inside a settlement. Not the export_descr_buildings record - that is BuildingType.

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `chainName` | `string` | read-only | The building chain name. |
| `factionId` | `int` | read/write | The faction whose version of this building this is - it picks the model and the card, not the owner. |
| `generation` | `int` | read-only | The slot's reuse counter; 0 for the id-addressed types. Together with index it is the reference's whole identity, and it is what makes a stale reference detectable after the slot is handed to a different object. |
| `health` | `int` | read/write | Health as a percentage, 0-100. Writing repairs or damages by the difference, which keeps the defences' battle-damage table in step. |
| `index` | `int` | read-only | The object's slot in its verification table. For the id-addressed types (Faction, Region) this is the id itself. |
| `level` | `int` | read/write | The building's level within its chain. Writing goes through the engine's level_set, which stamps the creating faction and seeds the pools the level grants. |
| `levelName` | `string` | read-only | The name of the current level. |
| `settlement` | `Settlement` | read-only | The settlement this building is in. Immutable. |
| `type` | `BuildingType` | read-only | The export_descr_buildings record this is an instance of. Immutable. |
| `valid` | `bool` | read-only | True while the object this reference names is still alive. Every other member of a dead reference reads null; reading one is never an error. |

## Methods

### isValid

```
Building.isValid() -> bool
```

The `valid` property, for callers who prefer a call.

**Returns** `bool` — True while the object is still alive.

