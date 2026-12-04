# MercenaryPoolUnit

*Squirrel (house API) · type*

One hireable entry in a mercenary pool. Addressed by (pool, entry).

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `available` | `float` | read/write | How many are available now. Replenishment is gradual, so this is a float. |
| `cost` | `int` | read/write | Hire cost. |
| `crusadingOnly` | `int` | read/write | Non-zero when only crusading armies may hire this. Medieval II only. |
| `endYear` | `int` | read/write | Last year hireable. Medieval II only. |
| `entryIndex` | `int` | read-only | Its slot in the pool. |
| `experience` | `int` | read/write | Experience the hired unit starts with. |
| `generation` | `int` | read-only | The slot's reuse counter; 0 for the id-addressed types. Together with index it is the reference's whole identity, and it is what makes a stale reference detectable after the slot is handed to a different object. |
| `index` | `int` | read-only | The object's slot in its verification table. For the id-addressed types (Faction, Region) this is the id itself. |
| `maxUnits` | `int` | read/write | The pool cap for this entry. |
| `pool` | `MercenaryPool?` | read-only | The owning pool. |
| `poolIndex` | `int` | read-only | Which pool it is in. |
| `replenishMax` | `float` | read/write | Maximum replenishment per turn. |
| `replenishMin` | `float` | read/write | Minimum replenishment per turn. |
| `startYear` | `int` | read/write | First year hireable. Medieval II only. |
| `unitType` | `UnitType?` | read/write | The unit type this entry hires. |
| `valid` | `bool` | read-only | True while the object this reference names is still alive. Every other member of a dead reference reads null; reading one is never an error. |

## Methods

### isValid

```
MercenaryPoolUnit.isValid() -> bool
```

The `valid` property, for callers who prefer a call.

**Returns** `bool` — True while the object is still alive.

### setReligion

```
MercenaryPoolUnit.setReligion(religionId: int, required: bool) -> bool
```

Add or remove a religion requirement. Medieval II only.

| Parameter | Type | Description |
| --- | --- | --- |
| `religionId` | `int` |  |
| `required` | `bool` |  |

**Returns** `bool`

