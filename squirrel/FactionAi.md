# FactionAi

*Squirrel (house API) · type*

A faction's campaign AI controller. Held by faction id, so it stays usable outside the aiTurn hook.

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `faction` | `Faction?` | read-only | The faction this AI controller belongs to. Immutable - the controller is created with its faction. |
| `factionId` | `int` | read-only | That faction's id. |
| `generation` | `int` | read-only | The slot's reuse counter; 0 for the id-addressed types. Together with index it is the reference's whole identity, and it is what makes a stale reference detectable after the slot is handed to a different object. |
| `index` | `int` | read-only | The object's slot in its verification table. For the id-addressed types (Faction, Region) this is the id itself. |
| `ltgd` | `FactionLtgd?` | read-only | The long-term goal director: who to fight, who to ally with, how hard to defend. |
| `productionAi` | `FactionProductionAi?` | read-only | The faction-wide production priorities and the per-region controllers under them. |
| `valid` | `bool` | read-only | True while the object this reference names is still alive. Every other member of a dead reference reads null; reading one is never an error. |

## Methods

### isValid

```
FactionAi.isValid() -> bool
```

The `valid` property, for callers who prefer a call.

**Returns** `bool` — True while the object is still alive.

