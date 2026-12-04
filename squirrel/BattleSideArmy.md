# BattleSideArmy

*Squirrel (house API) · type*

One army's slot on its side. Identified by the army, so it reads null the moment that army is gone.

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `army` | `Army?` | read-only | The army this slot holds. |
| `canWithdraw` | `bool` | read/write | Whether this army may withdraw from the battlefield. |
| `deploymentArea` | `DeploymentArea?` | read-only | Its first deployment area. |
| `deploymentAreaCount` | `int` | read-only | How many deployment areas it has. |
| `generation` | `int` | read-only | The slot's reuse counter; 0 for the id-addressed types. Together with index it is the reference's whole identity, and it is what makes a stale reference detectable after the slot is handed to a different object. |
| `index` | `int` | read-only | The object's slot in its verification table. For the id-addressed types (Faction, Region) this is the id itself. |
| `isReinforcement` | `bool` | read-only | Whether it came on as a reinforcement. |
| `valid` | `bool` | read-only | True while the object this reference names is still alive. Every other member of a dead reference reads null; reading one is never an error. |

## Methods

### deploymentAreaAt

```
BattleSideArmy.deploymentAreaAt(index: int) -> DeploymentArea?
```

A deployment area by index, 0-based.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` |  |

**Returns** `DeploymentArea?`

### isValid

```
BattleSideArmy.isValid() -> bool
```

The `valid` property, for callers who prefer a call.

**Returns** `bool` — True while the object is still alive.

