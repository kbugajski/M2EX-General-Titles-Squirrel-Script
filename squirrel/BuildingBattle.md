# BuildingBattle

*Squirrel (house API) · type*

A building inside a settlement battle - a wall segment, a tower, a gate, a plaza building. Generation-counted, so one that was destroyed reads dead rather than as freed memory.

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `alliance` | `int` | read/write | Which side holds it. Writing a gate also swings it to match the new owner. |
| `breached` | `bool` | read/write | Whether this wall has been breached. Writing sets the flag only; the hole comes from damage. Medieval II only. |
| `controllingUnit` | `Unit?` | read-only | The unit manning this tower, or null. Medieval II only. |
| `dockable` | `bool` | read-only | Whether a siege tower or ladder can dock against it. Medieval II only. |
| `faction` | `Faction?` | read/write | The owning faction. |
| `factionId` | `int` | read/write | The owning faction's id. |
| `fireDamage` | `float` | read-only | Accumulated fire damage. |
| `fireLevel` | `float` | read-only | How far the fire has taken hold. |
| `generation` | `int` | read-only | The slot's reuse counter; 0 for the id-addressed types. Together with index it is the reference's whole identity, and it is what makes a stale reference detectable after the slot is handed to a different object. |
| `health` | `int` | read-only | Its remaining health. |
| `index` | `int` | read-only | Its index in its residence's building list. |
| `isBurning` | `bool` | read-only | Whether it is on fire. |
| `maxHealth` | `int` | read-only | Its full health. |
| `perimeter` | `int` | read-only | Which wall ring it is on, or -1. Medieval II only. |
| `posX` | `float` | read-only | Its position. x and z are the ground plane, y is the height. |
| `posY` | `float` | read-only | Its height. |
| `posZ` | `float` | read-only | Its position. |
| `residence` | `BattleResidence?` | read-only | The settlement or fort it belongs to. |
| `type` | `int` | read-only | 0 ambient, 1 major, 2 wall, 3 tower, 4 gate, 5 gatehouse (Medieval II only). |
| `valid` | `bool` | read-only | True while the object this reference names is still alive. Every other member of a dead reference reads null; reading one is never an error. |

## Methods

### isValid

```
BuildingBattle.isValid() -> bool
```

The `valid` property, for callers who prefer a call.

**Returns** `bool` — True while the object is still alive.

### stats

```
BuildingBattle.stats() -> table?
```

Its descr_walls record, as a read-only table: name, flammability, impactDamage, fullHealth, controlAreaRadiusSquared, needsManning, healthExcluded, isSelectable, towerStatsCount. The radius is SQUARED, as the engine stores it.

**Returns** `table?`

### towerStats

```
BuildingBattle.towerStats(index: int) -> table?
```

One firing level of a tower or gatehouse, 0-based, as a read-only table: fireAngle (a cosine, not degrees), slotYawMin/Max, slotPitchMin/Max, reloadMs, reloadMsFlaming. Medieval II only.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` | 0 .. stats().towerStatsCount-1. |

**Returns** `table?`

