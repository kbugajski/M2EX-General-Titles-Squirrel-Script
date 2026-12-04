# Battle

*Squirrel (house API) · type*

The running battle. Reads null whenever there is no battle - which is the first thing any battle script has to check.

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `aiEnabled` | `bool` | read/write | Whether the battle AI updates at all. |
| `attackerX` | `int` | read-only | The tile the attacker came from, or -1. |
| `attackerY` | `int` | read-only | The tile the attacker came from, or -1. |
| `attackingSide` | `int` | read-only | The attacking side's index, or -1. |
| `conflictType` | `int` | read-only | 0 successful ambush, 1 failed ambush, 2 open, 3 siege, 4 sally, 5 naval, 6 withdrawal, 7 meet enemy. |
| `defenderFled` | `bool` | read-only | Whether the defender fled before the assault. Medieval II only. |
| `defenderX` | `int` | read-only | The tile the defender came from. Medieval II only; -1 in Rome. |
| `defenderY` | `int` | read-only | The tile the defender came from. Medieval II only. |
| `defendingSide` | `int` | read-only | The defending side's index, or -1. |
| `finishTimer` | `int` | read-only | Ticks left in the finish countdown. |
| `generation` | `int` | read-only | The slot's reuse counter; 0 for the id-addressed types. Together with index it is the reference's whole identity, and it is what makes a stale reference detectable after the slot is handed to a different object. |
| `hidingEnabled` | `int` | read/write | Non-zero while units may hide. |
| `homeFactionId` | `int` | read/write | The faction that owns the settlement or fort being fought over, and supplies the ambient population. |
| `index` | `int` | read-only | The object's slot in its verification table. For the id-addressed types (Faction, Region) this is the id itself. |
| `isFortBattle` | `bool` | read-only | Whether a fort is present. |
| `isNight` | `bool` | read/write | Whether this is a night battle. Writing swaps the environment and the visibility rules with it. |
| `isRiverBattle` | `bool` | read-only | Whether this is a two-sided river battle. |
| `mapHeight` | `float` | read-only | The playable area's height in world units. |
| `mapWidth` | `float` | read-only | The playable area's width in world units. |
| `paused` | `bool` | read/write | Whether time is paused. Writing fans it out to every human player. |
| `phase` | `int` | read-only | The battle phase: 0 none, 1 setup, 2 delay, 3-4 deployment, 5 conflict, 6 end pending, 7 end, 8 finish countdown, 9 finished. |
| `playerArmyCount` | `int` | read-only | How many human players are in this battle. |
| `secondsPassed` | `float` | read-only | Battle seconds since the conflict phase began. |
| `sideCount` | `int` | read-only | How many sides are in this battle. At most 8. |
| `speed` | `float` | read/write | The time-rate multiplier. Must be positive. |
| `started` | `bool` | read-only | Whether battle setup has begun. True from setup, which is before the battle handler opens. |
| `strategyX` | `int` | read/write | The strategy-map tile the battle is on. |
| `strategyY` | `int` | read/write | The strategy-map tile the battle is on. |
| `tickCount` | `int` | read-only | AI ticks since the conflict phase began. |
| `ticksSinceStart` | `int` | read-only | AI ticks since the battlefield was entered - earlier than tickCount's zero. |
| `tideOfBattle` | `int` | read-only | Which side is strongest: 0 the enemies, 1 the player. Medieval II only. |
| `timeoutWinner` | `int` | read/write | Which side wins if the clock runs out, or -1 for none. |
| `unitSize` | `int` | read-only | The unit-size preset: 0 small, 1 normal, 2 large, 3 huge. Sizes between the presets round to the nearest. |
| `unitSizeMultiplier` | `float` | read-only | The continuous unit-size multiplier the engine stores. `unitSize` rounds it to the nearest of the four presets; this does not. |
| `valid` | `bool` | read-only | True while the object this reference names is still alive. Every other member of a dead reference reads null; reading one is never an error. |
| `wasAutoResolved` | `bool` | read-only | Whether this battle was auto-resolved. |

## Methods

### current

```
Battle.current() -> Battle?
```

The running battle, or null when there is none. THE entry point: it answers on the class too, so `Battle.current()` works before you have a reference.

**Returns** `Battle?`

### engines

```
Battle.engines() -> BattlefieldEngines?
```

The battlefield's siege-engine list.

**Returns** `BattlefieldEngines?`

### factionSide

```
Battle.factionSide(factionId: int) -> int
```

Which side a faction is on. The faction id is zero-based.

| Parameter | Type | Description |
| --- | --- | --- |
| `factionId` | `int` |  |

**Returns** `int` — -1 when that faction is not in this battle.

### fortInfo

```
Battle.fortInfo() -> table?
```

The fort being fought over, as a read-only table: fort, garrison, faction, ownerFactionId, creatorFactionId, fortificationLevel.

**Returns** `table?` — null when there is no fort.

### groundHeightAt

```
Battle.groundHeightAt(x: float, y: float) -> float?
```

The interpolated ground height at a battlefield position.

| Parameter | Type | Description |
| --- | --- | --- |
| `x` | `float` |  |
| `y` | `float` |  |

**Returns** `float?` — null when the position is off the grid.

### groupByLabel

```
Battle.groupByLabel(label: string) -> UnitGroup?
```

A unit group by its `define_unit_group` label.

| Parameter | Type | Description |
| --- | --- | --- |
| `label` | `string` |  |

**Returns** `UnitGroup?` — null when no group carries that label.

### isValid

```
Battle.isValid() -> bool
```

The `valid` property, for callers who prefer a call.

**Returns** `bool` — True while the object is still alive.

### isZoneValid

```
Battle.isZoneValid(zoneId: int) -> bool
```

Whether a zone id names a real zone. Medieval II only.

| Parameter | Type | Description |
| --- | --- | --- |
| `zoneId` | `int` |  |

**Returns** `bool`

### perimeterAt

```
Battle.perimeterAt(x: float, y: float) -> int?
```

Which settlement wall ring a position is inside, or -1 for outside. Medieval II only.

| Parameter | Type | Description |
| --- | --- | --- |
| `x` | `float` |  |
| `y` | `float` |  |

**Returns** `int?` — null in Rome.

### playerArmy

```
Battle.playerArmy(index: int) -> Army?
```

A human player's army by index, 0-based.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` | 0 .. playerArmyCount-1. |

**Returns** `Army?` — null when out of range.

### residence

```
Battle.residence() -> BattleResidence?
```

The settlement, fort or camp being fought over.

**Returns** `BattleResidence?` — null when there is none.

### side

```
Battle.side(index: int) -> BattleSide?
```

A side by index, 0-based.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` | 0 .. sideCount-1. |

**Returns** `BattleSide?` — null when out of range.

### terrain

```
Battle.terrain() -> TerrainFeatures?
```

The AI's terrain analysis: the hills and ridge lines it plans around.

**Returns** `TerrainFeatures?` — null before the battle map has been analysed.

### tileAt

```
Battle.tileAt(x: float, y: float) -> BattleTile?
```

The 2-metre tile at a position.

| Parameter | Type | Description |
| --- | --- | --- |
| `x` | `float` |  |
| `y` | `float` |  |

**Returns** `BattleTile?` — null when the position is off the grid.

### unitByLabel

```
Battle.unitByLabel(label: string) -> Unit?
```

A unit by the script label a battle script gave it with `label_unit`.

| Parameter | Type | Description |
| --- | --- | --- |
| `label` | `string` |  |

**Returns** `Unit?` — null when no unit carries that label.

### zoneIdAt

```
Battle.zoneIdAt(x: float, y: float) -> int?
```

The pathfinding zone id at a position. Medieval II only.

| Parameter | Type | Description |
| --- | --- | --- |
| `x` | `float` |  |
| `y` | `float` |  |

**Returns** `int?` — null in Rome.

