# Unit

*Squirrel (house API) · type*

One unit inside an army. Held as a generation-counted handle, so a reference to a destroyed unit reads as null.

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `actionStatus` | `int` | read-only | The same as an index. Faster. |
| `actionStatusName` | `string` | read-only | What the unit is doing, as a name. |
| `actionType` | `int?` | read-only | ⚠ Always null. It would be a per-order action code read out of the unit's target array; orders here are a task stack, and the numbers actionStatus reports come from a different scale. Use actionStatus. |
| `aiData` | `UnitAiData?` | read-only | What the battle AI is currently thinking about this unit. Null unless the unit is under battle-AI control. |
| `ammo` | `int` | read-only | Missiles left across the unit. |
| `ammoMax` | `int` | read-only | Missiles the unit started with. |
| `angle` | `float` | read/write | Facing, in degrees. |
| `armourInBattle` | `int` | read/write | Base armour plus armour upgrades. |
| `armourLevel` | `int` | read/write | Armour upgrade level. The engine's setter only raises, never lowers. |
| `army` | `Army?` | read/write | The stack this unit belongs to. Writing TRANSFERS it, unhooking it from the old stack's list. |
| `attackInBattle` | `int` | read/write | Base attack plus weapon upgrades, as used in combat. |
| `canBeSeen` | `bool` | read/write | Whether the enemy can see the unit. Writing true also latches hasBeenSeen. |
| `chargeBonus` | `int` | read/write | Charge attack bonus, 0-63. |
| `chargeDecay` | `int` | read/write | How fast the charge bonus decays, 0-3. |
| `combatStatus` | `int` | read-only | How the unit is doing in melee: 0 not in combat, 1 winning big .. 7 losing big. |
| `controlStatus` | `int` | read/write | Who drives this unit: 0 player, 1 AI, 2 script, 3 formerly-scripted. |
| `crusade` | `Crusade?` | read/write | The crusade this unit has joined, or null. A unit on a jihad reads null - both hang off one engine pointer, so this tests the type. Writing joins; writing null abandons. Medieval II only. |
| `crusadeState` | `int` | read-only | Crusade participation state. Medieval II only. |
| `destinationX` | `float` | read-only | Where the current move order ends. |
| `destinationY` | `float` | read-only | See destinationX. |
| `engagedCount` | `int` | read-only | Enemy units in contact. |
| `experience` | `int` | read/write | Experience 0-9. Written down to every soldier and then re-derived, which is the only way it sticks. |
| `fatigue` | `int` | read-only | Fatigue as a 6-step level, 0 fresh .. 5 most tired. |
| `flankLeftState` | `int` | read-only | See flankRightState. |
| `flankLeftThreat` | `Unit?` | read-only | See flankRightThreat. |
| `flankRearState` | `int` | read-only | See flankRightState. |
| `flankRearThreat` | `Unit?` | read-only | See flankRightThreat. |
| `flankRightState` | `int` | read-only | 0 threatened, 1 open, 2 secure. |
| `flankRightThreat` | `Unit?` | read-only | The unit threatening that flank. |
| `formationAttBonus` | `int` | read/write | Extra hit chance from the current formation. |
| `formationDefBonus` | `int` | read/write | Extra armour from the current formation. |
| `formationType` | `int` | read-only | The unit's current formation type. |
| `general` | `Character?` | read/write | The named general whose bodyguard this is. Writing null detaches. |
| `generalsBonus` | `int` | read/write | The general's bonus applied to this unit. |
| `generation` | `int` | read-only | The slot's reuse counter; 0 for the id-addressed types. Together with index it is the reference's whole identity, and it is what makes a stale reference detectable after the slot is handed to a different object. |
| `group` | `UnitGroup?` | read/write | The unit group this unit is in. Writing null removes it. |
| `hasBeenSeen` | `bool` | read-only | Whether the enemy has ever seen the unit. |
| `hasMarchedOn` | `bool` | read/write | Whether this reinforcement has entered the playable area. Medieval II only. |
| `hasTargets` | `bool` | read-only | Whether the unit has an attack target. |
| `holyInspired` | `bool` | read/write | Whether the unit is near a great cross. Medieval II only. |
| `id` | `int` | read-only | The unit's stable id, 0 once it is defunct. |
| `inFormation` | `bool` | read-only | Whether every man is close enough to his slot. |
| `inGateHouseCount` | `int` | read-only | Gatehouse tunnels occupied. |
| `inTowerCount` | `int` | read-only | Siege-tower platforms occupied. |
| `index` | `int` | read-only | The object's slot in its verification table. For the id-addressed types (Faction, Region) this is the id itself. |
| `isCloseFormation` | `bool` | read/write | Close rather than loose spacing. Writing re-spaces the formation. |
| `isCrusading` | `bool` | read-only | Whether the unit has joined a crusade or a jihad. |
| `isDead` | `bool` | read-only | Whether the unit has no men left. |
| `isEngaged` | `bool` | read-only | Whether an enemy is in contact. |
| `isFiring` | `bool` | read-only | Whether the unit is firing or reloading. |
| `isHalted` | `bool` | read/write | Whether no order is queued. Writing true halts the unit. |
| `isHidden` | `bool` | read/write | Whether the unit is hidden. Battle only. |
| `isIdle` | `bool` | read-only | Whether the unit is idling, hiding, taunting, celebrating or ready. |
| `isInfighting` | `bool` | read/write | Whether the unit is infighting. Medieval II only. Writing true requests it. |
| `isMercenary` | `bool` | read/write | Whether this instance was hired as a mercenary. |
| `isOnWalls` | `bool` | read-only | Whether any of it is on a wall, tower or gatehouse. |
| `isRunning` | `bool` | read-only | Whether the unit is set to run. |
| `isUnderFire` | `bool` | read-only | Whether anything is shooting at it - missile or artillery, tower or unit. |
| `morale` | `int` | read/write | Morale as a 7-step state, 0 berserk .. 6 routing. Writing LOCKS it there - the only write that survives the next tick. |
| `mountClass` | `int` | read-only | The unit's mount class. |
| `movePoints` | `float` | read/write | Campaign movement points left. |
| `name` | `string` | read/write | The unit's custom (legion) name. Nothing populates it at recruit time, so it reads "" unless a script or a save set it. |
| `nearbyEnemyCount` | `int` | read-only | Enemy units in close proximity, max 4. |
| `nearbyFriendlyCount` | `int` | read-only | Friendly units in close proximity, max 4. |
| `onWallsCount` | `int` | read-only | Wall platforms this unit occupies. |
| `rations` | `int` | read-only | The unit's ration stock, re-seeded every turn. |
| `retrainingSettlement` | `Settlement?` | read/write | The settlement retraining this unit. |
| `siegeEngineCount` | `int` | read-only | Siege engines this unit carries. |
| `soldiers` | `int` | read/write | Men on the campaign map. Writing 0 or less kills the unit; growing replenishes; shrinking removes soldiers properly rather than truncating a count. |
| `soldiersFled` | `int` | read-only | Men who have fled the battlefield. |
| `soldiersInBattle` | `int` | read-only | Men still alive on the battlefield. |
| `soldiersMax` | `int` | read-only | The type's full strength at the current size setting. |
| `specialAbilityActive` | `bool` | read/write | Whether the special ability is running. |
| `stakesUsed` | `bool` | read/write | Whether the stakes are planted. Medieval II only. |
| `towersFiringAtCount` | `int` | read-only | Buildings shooting at this unit, missiles and artillery both. |
| `type` | `UnitType?` | read/write | The unit's EDU record. Writing it retypes the unit and re-derives its soldier data, movement points and rations. |
| `unableToFire` | `bool` | read/write | Whether the last fire order failed. Medieval II only. |
| `unitsFiringAtCount` | `int` | read-only | Units shooting at this unit, missiles and artillery both. |
| `valid` | `bool` | read-only | True while the object this reference names is still alive. Every other member of a dead reference reads null; reading one is never an error. |
| `weaponLevel` | `int` | read/write | Weapon upgrade level. Only raises, as above. |
| `x` | `float` | read-only | The unit's formation origin. Use placeAt to move it. |
| `y` | `float` | read-only | Height. |
| `z` | `float` | read-only | See x. |

## Methods

### attackBuilding

```
Unit.attackBuilding(building: BuildingBattle) -> bool
```

Attack a battle building, docking towers and ladders included.

| Parameter | Type | Description |
| --- | --- | --- |
| `building` | `BuildingBattle` |  |

**Returns** `bool`

### attackClosest

```
Unit.attackClosest(arcDegrees: float, run: bool) -> bool
```

Sweep an arc in front and attack the nearest enemy in it.

| Parameter | Type | Description |
| --- | --- | --- |
| `arcDegrees` | `float` | the half-arc. |
| `run` | `bool` |  |

**Returns** `bool` — false when nothing was found.

### attackUnit

```
Unit.attackUnit(target: Unit, run: bool) -> bool
```

Attack another unit. A missile unit out of ammo uses its secondary weapon.

| Parameter | Type | Description |
| --- | --- | --- |
| `target` | `Unit` |  |
| `run` | `bool` |  |

**Returns** `bool`

### changeFormation

```
Unit.changeFormation(formationType: int) -> bool
```

Change the unit's formation.

| Parameter | Type | Description |
| --- | --- | --- |
| `formationType` | `int` |  |

**Returns** `bool`

### collectEngine

```
Unit.collectEngine(engineIndex: int) -> bool
```

Order the unit to pick up one of its siege engines, by index.

| Parameter | Type | Description |
| --- | --- | --- |
| `engineIndex` | `int` |  |

**Returns** `bool`

### deployStakes

```
Unit.deployStakes() -> bool
```

Plant stakes, retracting an existing field first. Medieval II only.

**Returns** `bool`

### engaged

```
Unit.engaged(index: int) -> Unit?
```

An engaged enemy unit.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` |  |

**Returns** `Unit?`

### halt

```
Unit.halt() -> bool
```

Stop whatever the unit is doing.

**Returns** `bool`

### hasAttribute

```
Unit.hasAttribute(attribute: string) -> bool
```

Whether the EDU record carries an attribute.

| Parameter | Type | Description |
| --- | --- | --- |
| `attribute` | `string` |  |

**Returns** `bool`

### hasBattleProperty

```
Unit.hasBattleProperty(property: int) -> bool
```

Whether guard mode / fire at will / skirmish is on.

| Parameter | Type | Description |
| --- | --- | --- |
| `property` | `int` | 1 guard, 2 fire at will, 4 skirmish. |

**Returns** `bool`

### isValid

```
Unit.isValid() -> bool
```

The `valid` property, for callers who prefer a call.

**Returns** `bool` — True while the object is still alive.

### kill

```
Unit.kill() -> bool
```

Remove the unit from its stack and destroy it. A named general's bodyguard takes the general with it.

**Returns** `bool`

### moveRelative

```
Unit.moveRelative(x: float, y: float, run: bool) -> bool
```

Move relative to the unit's own facing and front.

| Parameter | Type | Description |
| --- | --- | --- |
| `x` | `float` |  |
| `y` | `float` |  |
| `run` | `bool` |  |

**Returns** `bool`

### moveTo

```
Unit.moveTo(x: float, y: float, run: bool) -> bool
```

Order the unit to a battlefield position. Issue-and-return: true means accepted, not arrived.

| Parameter | Type | Description |
| --- | --- | --- |
| `x` | `float` |  |
| `y` | `float` |  |
| `run` | `bool` |  |

**Returns** `bool`

### moveToMissileRange

```
Unit.moveToMissileRange(target: Unit, run: bool) -> bool
```

Close to exactly primary missile range. Does nothing when already inside it.

| Parameter | Type | Description |
| --- | --- | --- |
| `target` | `Unit` |  |
| `run` | `bool` |  |

**Returns** `bool`

### moveToOrientation

```
Unit.moveToOrientation(x: float, y: float, widthInMen: int, angle: float, run: bool) -> bool
```

Move to a position with a given frontage and facing.

| Parameter | Type | Description |
| --- | --- | --- |
| `x` | `float` |  |
| `y` | `float` |  |
| `widthInMen` | `int` | 0 leaves it alone. |
| `angle` | `float` | degrees. |
| `run` | `bool` |  |

**Returns** `bool`

### nearbyEnemy

```
Unit.nearbyEnemy(index: int) -> Unit?
```

A nearby enemy unit.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` |  |

**Returns** `Unit?`

### nearbyFriendly

```
Unit.nearbyFriendly(index: int) -> Unit?
```

A nearby friendly unit.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` |  |

**Returns** `Unit?`

### placeAt

```
Unit.placeAt(x: float, y: float, angle: float, widthInMen: int) -> bool
```

Teleport the unit into position, clearing its order queue.

| Parameter | Type | Description |
| --- | --- | --- |
| `x` | `float` |  |
| `y` | `float` |  |
| `angle` | `float` | degrees. |
| `widthInMen` | `int` | 0 leaves the frontage alone. |

**Returns** `bool`

### release

```
Unit.release() -> bool
```

Hand the unit back to whoever should be driving it. Battle only.

**Returns** `bool`

### setBattleProperty

```
Unit.setBattleProperty(property: int, value: bool) -> bool
```

Turn one of guard mode / fire at will / skirmish on or off.

| Parameter | Type | Description |
| --- | --- | --- |
| `property` | `int` |  |
| `value` | `bool` |  |

**Returns** `bool`

### setParams

```
Unit.setParams(experience: int, armourLevel: int, weaponLevel: int) -> bool
```

Set experience, armour and weapon at once and recompute the combat totals.

| Parameter | Type | Description |
| --- | --- | --- |
| `experience` | `int` |  |
| `armourLevel` | `int` |  |
| `weaponLevel` | `int` |  |

**Returns** `bool`

### setRunning

```
Unit.setRunning(run: bool) -> bool
```

Set the unit to run or walk.

| Parameter | Type | Description |
| --- | --- | --- |
| `run` | `bool` |  |

**Returns** `bool`

### siegeEngine

```
Unit.siegeEngine(index: int) -> SiegeEngine?
```

A siege engine this unit carries, 0-based.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` | 0 .. siegeEngineCount-1. |

**Returns** `SiegeEngine?` — null when out of range.

### targetUnit

```
Unit.targetUnit() -> Unit?
```

The unit this one is attacking.

**Returns** `Unit?`

### taunt

```
Unit.taunt() -> bool
```

Make the unit taunt.

**Returns** `bool`

### turn

```
Unit.turn(angle: float, relative: bool) -> bool
```

Turn to an absolute or relative angle.

| Parameter | Type | Description |
| --- | --- | --- |
| `angle` | `float` | degrees. |
| `relative` | `bool` |  |

**Returns** `bool`

### unitFiringAt

```
Unit.unitFiringAt(index: int) -> Unit?
```

A unit shooting at this one.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` |  |

**Returns** `Unit?`

### useSpecialAbility

```
Unit.useSpecialAbility(heroOnly: bool) -> bool
```

Use the unit's special ability.

| Parameter | Type | Description |
| --- | --- | --- |
| `heroOnly` | `bool` | true refuses when it has none. |

**Returns** `bool`

