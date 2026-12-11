# BattleUnit

*Squirrel (house API) · type*

A unit's battle statistics record - the SAME unit as `Unit`, seen from the battle's side, so it dies with the unit. Entirely read-only. Battle only.

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `experienceGained` | `int` | read-only | Experience gained in this battle. |
| `experienceStart` | `int` | read-only | Experience when the battle began. |
| `friendlyFireCasualties` | `int` | read-only | Soldiers killed by their own side. Medieval II only; 0 in Rome. |
| `generation` | `int` | read-only | The slot's reuse counter; 0 for the id-addressed types. Together with index it is the reference's whole identity, and it is what makes a stale reference detectable after the slot is handed to a different object. |
| `hasRouted` | `int` | read-only | 1 when the unit routed off the field. |
| `index` | `int` | read-only | The object's slot in its verification table. For the id-addressed types (Faction, Region) this is the id itself. |
| `isGeneralUnit` | `int` | read-only | 1 when this is the general's own unit. |
| `prisonersCaught` | `int` | read-only | Enemy soldiers it captured. |
| `shipDamage` | `int` | read-only | Its own ship damage: 0 none, 1 light, 2 medium, 3 heavy, 4 sunk. |
| `shipsSunk` | `int` | read-only | Enemy ships sunk. Naval battles only. |
| `soldiersEnd` | `int` | read-only | Soldiers remaining at the end. |
| `soldiersHealed` | `int` | read-only | Soldiers revived by a doctor. |
| `soldiersKilled` | `int` | read-only | Enemy soldiers THIS unit killed. |
| `soldiersLost` | `int` | read-only | Soldiers lost: killed plus captured plus fled. |
| `soldiersRallied` | `int` | read-only | Soldiers who fled and came back. |
| `soldiersRouted` | `int` | read-only | Soldiers who fled the battlefield. |
| `soldiersStart` | `int` | read-only | Soldiers it deployed with. |
| `soldiersTakenPrisoner` | `int` | read-only | Its own soldiers taken prisoner. |
| `unit` | `Unit?` | read-only | The unit these are for. |
| `valid` | `bool` | read-only | True while the object this reference names is still alive. Every other member of a dead reference reads null; reading one is never an error. |
| `valuePerSoldier` | `float` | read-only | Deployed strength divided by deployed soldier count. |

## Methods

### isValid

```
BattleUnit.isValid() -> bool
```

The `valid` property, for callers who prefer a call.

**Returns** `bool` — True while the object is still alive.

