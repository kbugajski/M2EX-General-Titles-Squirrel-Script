# Army

*Squirrel (house API) · type*

An army, navy or garrison stack. Held as a generation-counted handle, so a reference to a stack that has been destroyed reads as null.

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `armyBeingReinforced` | `Army?` | read/write | The army this one is reinforcing. |
| `bannerBlue` | `int` | read/write | See bannerRed. |
| `bannerGreen` | `int` | read/write | See bannerRed. |
| `bannerRed` | `int` | read/write | Red channel of this stack's own banner colour, 0-255. Only drawn once usesOwnBannerColour is true. Saved with the campaign. |
| `battleAlliance` | `int` | read/write | Which side of the battle the stack is on. |
| `battleFinished` | `bool` | read/write | Whether the stack's battle has just finished. |
| `battleOutcome` | `int` | read/write | How far post-battle resolution has got: 0 none, 1 engagement, 2 phase 1, 3 phase 2. |
| `besiegedFort` | `Fort?` | read-only | The fort under siege. |
| `besiegedSettlement` | `Settlement?` | read-only | The settlement under siege. |
| `blockedPort` | `Port?` | read/write | The port this fleet is blockading. Writing a port starts the blockade and both sides of the relation are written; writing null lifts it. Refused when the fleet has no general or the port is already blockaded. |
| `canRetreat` | `bool` | read/write | Whether the stack may retreat from a campaign battle. |
| `characterCount` | `int` | read-only | Travelling characters: agents and secondary generals, not the leader. |
| `commandingArmy` | `Army?` | read/write | The army whose orders this AI stack follows. Medieval II only. |
| `deadUnitCount` | `int` | read-only | Units that died or fled in the current battle. Zero on the campaign map. |
| `faction` | `Faction?` | read/write | The owning faction. Writing reassigns it without re-homing the stack in either faction's army list - sharp, and deliberately so. |
| `generalCommandRadius` | `float` | read-only | The general's command radius, in metres. The engine only stores the square, so this is its root; `generalCommandRadiusSquared` is the stored value if you were going to square it again anyway. |
| `generalCommandRadiusSquared` | `float` | read-only | The general's command radius squared - the number the engine actually keeps. |
| `generalDeathTimer` | `int` | read-only | Ticks left on the recently-died-general window, -1 when he is alive. |
| `generalMoraleBonus` | `int` | read-only | The general's morale bonus to his troops. |
| `generalRoutTimer` | `int` | read-only | Ticks left on the recently-fled window. |
| `generation` | `int` | read-only | The slot's reuse counter; 0 for the id-addressed types. Together with index it is the reference's whole identity, and it is what makes a stale reference detectable after the slot is handed to a different object. |
| `hasGivenUp` | `bool` | read/write | Whether the stack has lost all hope. Writing true forces it; false is refused, because the engine's mutator is one-way. |
| `inBattle` | `bool` | read-only | Whether the stack is in a battle right now. |
| `index` | `int` | read-only | The object's slot in its verification table. For the id-addressed types (Faction, Region) this is the id itself. |
| `isBlockadingPort` | `bool` | read-only | Whether this fleet is blockading a port. |
| `isHalfDestroyed` | `bool` | read-only | Whether the stack has lost half its men. Medieval II only; false in Rome. |
| `isNavy` | `bool` | read/write | Whether this stack is a fleet. |
| `isReinforcement` | `bool` | read/write | Whether it entered as a reinforcement. |
| `isReinforcing` | `bool` | read-only | Whether it is marching on right now. |
| `isTired` | `bool` | read-only | Whether every unit is at least tired. Medieval II only. Not campaign fatigue. |
| `laddersBuilt` | `int` | read/write | Ladders built on the campaign map. Writing sets the in-battle count too. |
| `laddersRemaining` | `int` | read/write | Ladders still standing in the battle. Reset from laddersBuilt at battle open. |
| `leader` | `Character?` | read/write | The general, or null for an unled garrison stack. |
| `moraleBroken` | `bool` | read-only | Whether so few men are left that every unit takes a morale penalty. |
| `ramsBuilt` | `int` | read/write | Rams built. |
| `ramsRemaining` | `int` | read/write | Rams still standing. |
| `reformPointX` | `float` | read/write | Where fleeing units head to reform. |
| `reformPointY` | `float` | read/write | See reformPointX. |
| `regionId` | `int` | read/write | The region the stack stands in. |
| `siege` | `Army?` | read-only | Non-null while this stack is besieging something - it hands back the stack itself, because the siege's members live on this class. |
| `siegeAssaults` | `int?` | read-only | How many times it has assaulted. |
| `siegeCasualties` | `int?` | read/write | Casualties the besieger has taken. |
| `siegeFinished` | `bool?` | read-only | Whether the siege has ended. |
| `siegeQueueCount` | `int?` | read-only | Items in the equipment build queue, 0-25. |
| `siegeSoldiersAtStart` | `int?` | read-only | Men the besieger had when the siege began - what the surrender check divides by. |
| `siegeTurns` | `int?` | read-only | Turns the siege has lasted, null when not besieging. |
| `strength` | `int` | read-only | Combat potential. Reads 0 once the stack has given up. |
| `strengthAtStart` | `int` | read-only | What strength was when the battle opened. |
| `subFactionId` | `int` | read/write | The rebel sub-faction, for slave-faction stacks. |
| `supportingArmies` | `int` | read/write | How many armies support this one. |
| `tileX` | `int?` | read-only | The tile the stack stands on, null when it has none. |
| `tileY` | `int?` | read-only | See tileX. |
| `towersBuilt` | `int` | read/write | Siege towers built. |
| `towersRemaining` | `int` | read/write | Siege towers still standing. |
| `transportedArmy` | `Army?` | read/write | The passengers this fleet carries. Writing null disembarks them. |
| `transportingNavy` | `Army?` | read/write | The fleet this army is aboard. Writing null disembarks. |
| `unitCount` | `int` | read-only | How many units are in the stack. |
| `unitGroupCount` | `int` | read-only | Unit-group slots. Battle only; zero otherwise. |
| `upkeepModifier` | `int` | read/write | The stack's wage adjustment, 0-100 percent. |
| `usesOwnBannerColour` | `bool` | read/write | Whether this stack draws its own banner colour instead of its faction's. False puts it back on the faction colour and leaves the three channels alone. |
| `valid` | `bool` | read-only | True while the object this reference names is still alive. Every other member of a dead reference reads null; reading one is never an error. |

## Methods

### attackArmy

```
Army.attackArmy(defender: Army) -> int
```

Attack another stack. Refused when the defender is inside a settlement or fort - that is an assault. Issue-and-return.

| Parameter | Type | Description |
| --- | --- | --- |
| `defender` | `Army` |  |

**Returns** `int` — 0 failed, 1 issued.

### besiegeFort

```
Army.besiegeFort(fort: Fort, assault: bool) -> bool
```

Besiege or assault a fort.

| Parameter | Type | Description |
| --- | --- | --- |
| `fort` | `Fort` |  |
| `assault` | `bool` |  |

**Returns** `bool`

### besiegeSettlement

```
Army.besiegeSettlement(settlement: Settlement, assault: bool) -> bool
```

Besiege or assault a settlement. Issue-and-return: the order is queued on the general and resolves over the following ticks.

| Parameter | Type | Description |
| --- | --- | --- |
| `settlement` | `Settlement` |  |
| `assault` | `bool` |  |

**Returns** `bool`

### blockadePort

```
Army.blockadePort(port: Port) -> bool
```

Blockade a port. Issue-and-return: the fleet paths to it. Writing `blockedPort` is the immediate state change.

| Parameter | Type | Description |
| --- | --- | --- |
| `port` | `Port` |  |

**Returns** `bool` — whether the order was issued.

### blockadePortAt

```
Army.blockadePortAt(x: int, y: int) -> bool
```

Blockade the port on a tile. Takes coordinates rather than a port, because there is no port reference type yet.

| Parameter | Type | Description |
| --- | --- | --- |
| `x` | `int` |  |
| `y` | `int` |  |

**Returns** `bool` — false when there is no port there.

### buildWatchtower

```
Army.buildWatchtower() -> bool
```

Build a watchtower on the stack's tile. The engine's checks run: a named general, not sieging, a valid tile, enough money.

**Returns** `bool`

### canAssault

```
Army.canAssault(target: Settlement) -> bool
```

Whether this stack could assault a settlement.

| Parameter | Type | Description |
| --- | --- | --- |
| `target` | `Settlement` |  |

**Returns** `bool`

### canAssaultFort

```
Army.canAssaultFort(target: Fort) -> bool
```

Whether this stack could assault a fort.

| Parameter | Type | Description |
| --- | --- | --- |
| `target` | `Fort` |  |

**Returns** `bool`

### canBesiege

```
Army.canBesiege(target: Settlement) -> bool
```

Whether this stack could besiege a settlement.

| Parameter | Type | Description |
| --- | --- | --- |
| `target` | `Settlement` |  |

**Returns** `bool`

### canBesiegeFort

```
Army.canBesiegeFort(target: Fort) -> bool
```

Whether this stack could besiege a fort.

| Parameter | Type | Description |
| --- | --- | --- |
| `target` | `Fort` |  |

**Returns** `bool`

### character

```
Army.character(index: int) -> Character?
```

A travelling character by index.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` |  |

**Returns** `Character?`

### countUnitsOfCategory

```
Army.countUnitsOfCategory(category: int) -> int
```

Units of one category in the stack.

| Parameter | Type | Description |
| --- | --- | --- |
| `category` | `int` |  |

**Returns** `int`

### createUnit

```
Army.createUnit(typeName: string, experience: int, armourLevel: int, weaponLevel: int, soldiers: int) -> Unit?
```

Create a unit in this stack by its export_descr_unit name.

| Parameter | Type | Description |
| --- | --- | --- |
| `typeName` | `string` |  |
| `experience` | `int` |  |
| `armourLevel` | `int` |  |
| `weaponLevel` | `int` |  |
| `soldiers` | `int` | negative for the type's default. |

**Returns** `Unit?` — null when the type is unknown or the stack is full.

### createUnitOfType

```
Army.createUnitOfType(type: UnitType, experience: int, armourLevel: int, weaponLevel: int, soldiers: int) -> Unit?
```

Create a unit in this stack from a UnitType.

| Parameter | Type | Description |
| --- | --- | --- |
| `type` | `UnitType` |  |
| `experience` | `int` |  |
| `armourLevel` | `int` |  |
| `weaponLevel` | `int` |  |
| `soldiers` | `int` |  |

**Returns** `Unit?`

### deadUnit

```
Army.deadUnit(index: int) -> Unit?
```

A dead-or-fled unit by index.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` |  |

**Returns** `Unit?`

### defineUnitGroup

```
Army.defineUnitGroup(name: string, seedUnit: Unit) -> UnitGroup?
```

Put a unit into the stack's first free unit-group slot. Battle only. The name goes into the battle script's own label table, so the DSL and the `unit_group_*` script commands resolve the group by it afterwards.

| Parameter | Type | Description |
| --- | --- | --- |
| `name` | `string` |  |
| `seedUnit` | `Unit` |  |

**Returns** `UnitGroup?` — null when every slot is in use.

### inFort

```
Army.inFort() -> Fort?
```

The fort this stack garrisons.

**Returns** `Fort?` — null when it is not in one.

### inSettlement

```
Army.inSettlement() -> Settlement?
```

The settlement this stack garrisons.

**Returns** `Settlement?` — null when it is not in one.

### isAllyTo

```
Army.isAllyTo(other: Army) -> bool
```

Whether another stack's faction is allied to this one's. Strict alliance only; same faction is always an ally.

| Parameter | Type | Description |
| --- | --- | --- |
| `other` | `Army` |  |

**Returns** `bool`

### isAllyToFaction

```
Army.isAllyToFaction(other: Faction) -> bool
```

Whether this stack is allied to a faction.

| Parameter | Type | Description |
| --- | --- | --- |
| `other` | `Faction` |  |

**Returns** `bool`

### isEnemyTo

```
Army.isEnemyTo(other: Army) -> bool
```

Whether another stack's faction is at war with this one's. Same faction is never an enemy.

| Parameter | Type | Description |
| --- | --- | --- |
| `other` | `Army` |  |

**Returns** `bool`

### isEnemyToFaction

```
Army.isEnemyToFaction(other: Faction) -> bool
```

Whether this stack is at war with a faction.

| Parameter | Type | Description |
| --- | --- | --- |
| `other` | `Faction` |  |

**Returns** `bool`

### isValid

```
Army.isValid() -> bool
```

The `valid` property, for callers who prefer a call.

**Returns** `bool` — True while the object is still alive.

### liftBlockade

```
Army.liftBlockade() -> bool
```

End the blockade this fleet is maintaining.

**Returns** `bool` — false when it was not blockading.

### liftSiege

```
Army.liftSiege() -> bool
```

End the siege this stack is conducting.

**Returns** `bool` — false when it was not besieging.

### mergeInto

```
Army.mergeInto(target: Army, force: bool) -> Army?
```

Merge this stack into another; the target absorbs it.

| Parameter | Type | Description |
| --- | --- | --- |
| `target` | `Army` |  |
| `force` | `bool` | false runs the engine's can-receive check first. |

**Returns** `Army?` — the surviving stack.

### moveTo

```
Army.moveTo(x: int, y: int, forceMerge: bool) -> Army?
```

Move the whole stack to a tile, merging into whatever is there.

| Parameter | Type | Description |
| --- | --- | --- |
| `x` | `int` |  |
| `y` | `int` |  |
| `forceMerge` | `bool` |  |

**Returns** `Army?` — the stack the units ended up in.

### releaseUnits

```
Army.releaseUnits() -> bool
```

Hand every unit back to whoever should be driving it. Battle only.

**Returns** `bool`

### setControlStatus

```
Army.setControlStatus(status: int) -> bool
```

Set every unit's control status: 0 player, 1 AI, 2 script, 3 formerly-scripted.

| Parameter | Type | Description |
| --- | --- | --- |
| `status` | `int` |  |

**Returns** `bool`

### siegeQueueItem

```
Army.siegeQueueItem(index: int) -> table?
```

One item of the siege-equipment queue, as a read-only table of type, frozen, valid, cost, remainingCost, percentComplete.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` |  |

**Returns** `table?` — null when out of range or not besieging.

### sortUnits

```
Army.sortUnits(key1: int, key2: int, key3: int) -> bool
```

Reorder the stack by up to three sort keys, most significant first. The general's bodyguard always stays first.

| Parameter | Type | Description |
| --- | --- | --- |
| `key1` | `int` | 0 for none. |
| `key2` | `int` |  |
| `key3` | `int` |  |

**Returns** `bool`

### unit

```
Army.unit(index: int) -> Unit?
```

A unit by index, 0-based.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` |  |

**Returns** `Unit?` — null when out of range.

### unitGroup

```
Army.unitGroup(index: int) -> UnitGroup?
```

A unit group by slot index. Battle only.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` |  |

**Returns** `UnitGroup?`

