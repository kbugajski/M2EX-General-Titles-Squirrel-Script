# FactionPairAiStats

*Squirrel (house API) · type*

The campaign AI's picture of one faction's position relative to another. Not symmetric - (a, b) and (b, a) are different rows.

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `frontlineStrength` | `int` | read/write | Free army strength in provinces bordering the other faction. |
| `generation` | `int` | read-only | The slot's reuse counter; 0 for the id-addressed types. Together with index it is the reference's whole identity, and it is what makes a stale reference detectable after the slot is handed to a different object. |
| `hasAllianceAgainst` | `bool` | read/write | Whether an alliance exists directed against the other faction. |
| `index` | `int` | read-only | The object's slot in its verification table. For the id-addressed types (Faction, Region) this is the id itself. |
| `isStrongestNeighbour` | `bool` | read/write | Whether the other faction is the strongest of this one's neighbours. |
| `isWeakestNeighbour` | `bool` | read/write | ...and whether it is the weakest. |
| `sharedBorderLength` | `int` | read/write | Shared border length, in tiles. |
| `valid` | `bool` | read-only | True while the object this reference names is still alive. Every other member of a dead reference reads null; reading one is never an error. |

## Methods

### isValid

```
FactionPairAiStats.isValid() -> bool
```

The `valid` property, for callers who prefer a call.

**Returns** `bool` — True while the object is still alive.

