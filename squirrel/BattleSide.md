# BattleSide

*Squirrel (house API) · type*

One side of the battle - what the engine calls an alliance. Addressed by its index, 0 .. sideCount-1. Battle only.

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `activeStrength` | `int` | read/write | Strength of the armies on the field. |
| `ai` | `BattleAi?` | read-only | This side's battle AI, or null. |
| `armyCount` | `int` | read-only | How many armies this side has. Not writable: it is the length of the alliance's army list, and an entry is an ARMY with its deployment areas and reinforcement style. |
| `canDeploy` | `bool` | read/write | Whether this side gets a deployment phase. Writable: nothing recomputes it, and the deployment phase reads it live. |
| `canWithdraw` | `bool` | read/write | Whether this side may withdraw. The writable flag is per army. Writable: this is the ALLIANCE flag, taken as an AND over its armies when they were added. The per-army flag is `battleSideArmy.canWithdraw` and does not follow. |
| `combatStatus` | `int` | read-only | How this side is faring, as an Enum.CombatStatus value - the winning-or-losing half of what the native power bar's tooltip says. |
| `factionCount` | `int` | read-only | How many factions are on this side. Not writable: it is the length of the faction list, and factions are registered when their first army joins. |
| `generation` | `int` | read-only | The slot's reuse counter; 0 for the id-addressed types. Together with index it is the reference's whole identity, and it is what makes a stale reference detectable after the slot is handed to a different object. |
| `index` | `int` | read-only | The object's slot in its verification table. For the id-addressed types (Faction, Region) this is the id itself. |
| `isDefender` | `bool` | read/write | Whether this side is defending. A hint to the AI and the advisor. |
| `pendingReinforcementCount` | `int` | read-only | How many reinforcement armies are still waiting. Not writable: it is the length of the pending-reinforcement list, and an entry carries the army it reinforces and the time it arrives. |
| `relativeStrength` | `float` | read/write | 0 when everybody is dead or routing, 1 when this is the only side left. |
| `result` | `int` | read/write | -1 undecided, 0 lose, 1 draw, 2 win. |
| `sharedDeploymentArea` | `DeploymentArea?` | read-only | The zone this whole side deploys in - what the native radar outlines. Null when the side has none, in which case each army's own deploymentArea is all there is. |
| `startingSoldiers` | `int` | read/write | Soldiers this side started with. Writable: accumulated at setup and not recomputed; the results screen divides by it. |
| `success` | `int` | read/write | 0 close, 1 average, 2 clear, 3 crushing. |
| `totalStrength` | `int` | read/write | Strength including reinforcements not yet on field. |
| `valid` | `bool` | read-only | True while the object this reference names is still alive. Every other member of a dead reference reads null; reading one is never an error. |
| `winConditionCount` | `int` | read-only | How many victory conditions, at most 4. |

## Methods

### armySlot

```
BattleSide.armySlot(index: int) -> BattleSideArmy?
```

An army's slot on this side by index, 0-based.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` |  |

**Returns** `BattleSideArmy?`

### armyStats

```
BattleSide.armyStats(index: int) -> BattleArmy?
```

An army's battle statistics record by index, 0-based.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` |  |

**Returns** `BattleArmy?`

### faction

```
BattleSide.faction(index: int) -> Faction?
```

A faction on this side by index, 0-based.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` |  |

**Returns** `Faction?`

### hasFaction

```
BattleSide.hasFaction(factionId: int) -> bool
```

Whether a faction is on this side. Correct at any faction count.

| Parameter | Type | Description |
| --- | --- | --- |
| `factionId` | `int` |  |

**Returns** `bool`

### isValid

```
BattleSide.isValid() -> bool
```

The `valid` property, for callers who prefer a call.

**Returns** `bool` — True while the object is still alive.

### reinforcement

```
BattleSide.reinforcement(index: int) -> Army?
```

A pending reinforcement army by index, 0-based.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` |  |

**Returns** `Army?`

### winCondition

```
BattleSide.winCondition(index: int) -> int
```

A victory-condition code by index, 0-based. 0 destroy or rout enemy, 1 balance of strength, 2 destroy enemy strength, 3 capture location, 4 destroy character, 5 capture major settlement, 6 capture army settlement.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` | 0 .. winConditionCount-1. |

**Returns** `int` — -1 when out of range.

