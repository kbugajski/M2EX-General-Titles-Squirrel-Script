# BattleArmy

*Squirrel (house API) · type*

An army's battle statistics record. Entirely engine bookkeeping, so entirely read-only. Battle only.

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `army` | `Army?` | read-only | The army these are for. |
| `battleOdds` | `float` | read-only | The odds it was given of winning. |
| `general` | `Character?` | read-only | Its general, or null. |
| `generalHpRatioLost` | `float` | read-only | The fraction of the general's hitpoints lost. |
| `generalKills` | `int` | read-only | Enemies the general killed personally. |
| `generalsKilled` | `int` | read-only | Enemy generals this army killed. |
| `generation` | `int` | read-only | The slot's reuse counter; 0 for the id-addressed types. Together with index it is the reference's whole identity, and it is what makes a stale reference detectable after the slot is handed to a different object. |
| `index` | `int` | read-only | The object's slot in its verification table. For the id-addressed types (Faction, Region) this is the id itself. |
| `initialStrength` | `float` | read-only | Its strength when it deployed. |
| `unitCount` | `int` | read-only | How many units have statistics records. |
| `valid` | `bool` | read-only | True while the object this reference names is still alive. Every other member of a dead reference reads null; reading one is never an error. |

## Methods

### isValid

```
BattleArmy.isValid() -> bool
```

The `valid` property, for callers who prefer a call.

**Returns** `bool` — True while the object is still alive.

### unitStats

```
BattleArmy.unitStats(index: int) -> BattleUnit?
```

A unit's statistics record by index, 0-based.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` |  |

**Returns** `BattleUnit?`

