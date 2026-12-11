# UnitAiData

*Squirrel (house API) · type*

The battle AI's working notes on one unit: which objective has claimed it, whether the melee manager has taken it over, and where the AI wants it standing. Rewritten every AI tick - read it, do not keep it. Battle only.

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `generation` | `int` | read-only | The slot's reuse counter; 0 for the id-addressed types. Together with index it is the reference's whole identity, and it is what makes a stale reference detectable after the slot is handed to a different object. |
| `group` | `UnitGroup?` | read-only | The AI's own unit group. ⚠ Reads null, and will keep reading null: a UnitGroup names one of an army's twenty numbered group slots and the AI builds its groups outside the army. Use `groupUnitCount` / `groupUnitsInMelee`, or `Unit.group`. |
| `groupUnitCount` | `int` | read-only | How many units the AI group controls. 0 when the unit is in no AI group. |
| `groupUnitsInMelee` | `int` | read-only | How many of that group's units the melee manager currently has. |
| `inMelee` | `bool` | read/write | Whether the melee manager, rather than the unit's group, is giving this unit its orders. Writing it hands the unit over or takes it back, moving it between the AI group's controlled list and its in-melee list - the same call the melee manager makes. |
| `index` | `int` | read-only | The object's slot in its verification table. For the id-addressed types (Faction, Region) this is the id itself. |
| `isAvailable` | `bool` | read/write | Whether another objective may claim this unit - the other half of objective. Writing true RELEASES the unit from the objective holding it, false claims it back, both through the objective's own add / remove. Refused when no objective holds it. |
| `meleeHint` | `int` | read-only | What the AI wants the melee manager to do with this unit - attack, hold, pull back. |
| `objective` | `BattleObjective?` | read-only | The objective that has claimed this unit, or null when none has. |
| `releasedFromMelee` | `bool` | read-only | The melee manager has just let this unit go and it is waiting for a fresh order. |
| `targetX` | `float` | read-only | Where the AI wants the middle of this unit's front rank. |
| `targetY` | `float` | read-only | The other half of `targetX`. |
| `unit` | `Unit?` | read-only | The unit these notes are about. |
| `valid` | `bool` | read-only | True while the object this reference names is still alive. Every other member of a dead reference reads null; reading one is never an error. |

## Methods

### isValid

```
UnitAiData.isValid() -> bool
```

The `valid` property, for callers who prefer a call.

**Returns** `bool` — True while the object is still alive.

