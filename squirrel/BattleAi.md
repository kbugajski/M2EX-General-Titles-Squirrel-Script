# BattleAi

*Squirrel (house API) · type*

One side's grand tactical AI. `plan` is the only writable member and it is how a script takes the battle over.

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `analyserPlan` | `int` | read-only | What the strategy analyser recommends. Medieval II only. |
| `defendAreaValid` | `bool` | read-only | Whether a defensive area has been picked. |
| `defendAreaX` | `float` | read-only | The defensive area's centre. x and z are the ground plane, y is the height. |
| `defendAreaY` | `float` | read-only | The defensive area's centre height. |
| `defendAreaZ` | `float` | read-only | The defensive area's centre. |
| `defendHill` | `TerrainHill?` | read-only | The hill the AI settled on defending, or null. |
| `defendRadius` | `float` | read-only | The defensive area's radius. |
| `difficulty` | `int` | read-only | The battle difficulty it was built with. |
| `generation` | `int` | read-only | The slot's reuse counter; 0 for the id-addressed types. Together with index it is the reference's whole identity, and it is what makes a stale reference detectable after the slot is handed to a different object. |
| `hasDeployed` | `bool` | read-only | Whether it has finished deploying. |
| `index` | `int` | read-only | The object's slot in its verification table. For the id-addressed types (Faction, Region) this is the id itself. |
| `isAmbush` | `bool` | read-only | Whether it is running an ambush. |
| `isDefender` | `bool` | read-only | Whether the AI is playing the defender. |
| `isDeploying` | `bool` | read-only | Whether it is still deploying. |
| `objectiveCount` | `int` | read-only | How many objectives `objective(i)` will index: the player ones when there are any, the AI's own otherwise. |
| `plan` | `int` | read/write | The current plan: 0 do nothing, 1 attack all, 2 defend, 3 defend feature, 4 hide, 5 ambush, 6 scout, 7 withdraw, 8 attack settlement, 9 defend settlement, 10 sally out; write 11 to hand control back to the AI. Medieval II only - Rome's AI has no override flag and refuses the write. |
| `planAge` | `int` | read-only | Ticks the current plan has been running. |
| `planIsScripted` | `bool` | read-only | Whether the current plan was forced rather than chosen. Medieval II only. |
| `playerObjectiveCount` | `int` | read-only | How many player objectives have been added on top of the AI's own. |
| `previousPlan` | `int` | read-only | The plan before the current one. |
| `side` | `BattleSide?` | read-only | The side this AI plays for. |
| `unitCount` | `int` | read-only | How many units this AI controls - player-controlled units on the same side are not included. |
| `valid` | `bool` | read-only | True while the object this reference names is still alive. Every other member of a dead reference reads null; reading one is never an error. |
| `visibleEnemyCount` | `int` | read-only | How many enemy units it can see. |
| `wantsToSally` | `bool` | read-only | Whether the sally attack has been triggered. |

## Methods

### alliedInitialStrength

```
BattleAi.alliedInitialStrength() -> table?
```

This side's strength at the start, as a read-only table: soldierCount, melee, missile, siege, infantry, cavalry, total.

**Returns** `table?`

### alliedStrength

```
BattleAi.alliedStrength() -> table?
```

This side's strength now. Same keys.

**Returns** `table?`

### defendLine

```
BattleAi.defendLine() -> table?
```

The defensive line the AI is holding, as a read-only table: startX, startY, endX, endY, midX, midY, length. Medieval II only; all zeroes in Rome.

**Returns** `table?`

### enemyInitialStrength

```
BattleAi.enemyInitialStrength() -> table?
```

The enemy's strength at the start. Same keys.

**Returns** `table?`

### enemyStrength

```
BattleAi.enemyStrength() -> table?
```

The enemy's strength now. Same keys.

**Returns** `table?`

### enemyVisibleInitialStrength

```
BattleAi.enemyVisibleInitialStrength() -> table?
```

The visible part of the enemy's strength at the start. Same keys.

**Returns** `table?`

### enemyVisibleStrength

```
BattleAi.enemyVisibleStrength() -> table?
```

The visible part of the enemy's strength now. Same keys.

**Returns** `table?`

### isValid

```
BattleAi.isValid() -> bool
```

The `valid` property, for callers who prefer a call.

**Returns** `bool` — True while the object is still alive.

### objective

```
BattleAi.objective(index: int) -> BattleObjective?
```

An objective by index, 0-based.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` |  |

**Returns** `BattleObjective?`

### unit

```
BattleAi.unit(index: int) -> Unit?
```

A unit this AI controls, by index, 0-based.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` |  |

**Returns** `Unit?`

### visibleEnemy

```
BattleAi.visibleEnemy(index: int) -> Unit?
```

A visible enemy unit by index, 0-based.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` |  |

**Returns** `Unit?` — null when out of range, or when that unit has died and not yet been pruned.

