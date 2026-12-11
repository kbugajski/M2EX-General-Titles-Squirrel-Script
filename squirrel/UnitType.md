# UnitType

*Squirrel (house API) · type*

One record in export_descr_unit: the TYPE a unit is, not a unit.

Everything here is live and shared - a write changes the type for every unit of it, everywhere, immediately. The engine saves no change; re-apply from your own state after a load.

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `animalHealth` | `int` | read/write | Hit points per animal or extra. |
| `armourUpgradeCost` | `int` | read/write | Cost of one armour upgrade. |
| `bodyguardPool` | `bool` | read/write | In the faction's random general-unit rotation. |
| `canHorde` | `bool` | read/write | Can be part of a horde. |
| `canPhalanx` | `bool` | read/write | Can adopt the phalanx formation. |
| `canSap` | `bool` | read/write | Can dig a sap. |
| `canSwim` | `bool` | read/write | Can swim rivers. |
| `canWithdraw` | `bool` | read/write | Can withdraw from the field. |
| `cardImage` | `string` | read/write | Unit card image name. |
| `cardPicDir` | `string?` | read/write | Directory the unit card is looked up in, AHEAD of the faction directory. Medieval II only; null in Rome, whose record has no per-unit card directory. cardPath() already applies it - this is the raw field. |
| `category` | `int` | read/write | UNIT_CATEGORY. Changing it re-routes the attack and defence slots. |
| `chargeDistance` | `float` | read/write | Metres at which the unit begins its charge. |
| `description` | `string` | read/write | The long description. |
| `dictionary` | `string` | read/write | The string-table key the localised strings and both images derive from. |
| `discipline` | `int` | read/write | UNIT_DISCIPLINE. |
| `displayName` | `string` | read/write | The displayed unit name. Setting it needs no data/text entry. |
| `enduringFortitude` | `bool` | read/write | Limits each soldier to 1 hit point lost per battle-second. |
| `extrasCount` | `int` | read-only | Animals or engines attached to the unit. |
| `fatigueModifier` | `int` | read/write | Fatigue modifier, -20..20. |
| `fearless` | `bool` | read/write | Ignores fear; morale pins at high. |
| `forestModifier` | `int` | read/write | Combat modifier in forest. |
| `freeUpkeep` | `bool` | read/write | Eligible for a settlement's free-upkeep slots. |
| `generalUnit` | `bool` | read/write | Can be a general's bodyguard. |
| `generalUnitUpgrade` | `bool` | read/write | The post-reform bodyguard. |
| `generation` | `int` | read-only | The slot's reuse counter; 0 for the id-addressed types. Together with index it is the reference's whole identity, and it is what makes a stale reference detectable after the slot is handed to a different object. |
| `hardyLevel` | `int` | read/write | Fatigue points subtracted per update (0..123); hardy_x in EDU. |
| `health` | `int` | read/write | Hit points per soldier. |
| `height` | `float` | read/write | Soldier height. |
| `hideAnywhere` | `bool` | read/write | Can hide on any terrain. |
| `hideForest` | `bool` | read/write | Can hide in forest. |
| `hideLongGrass` | `bool` | read/write | Can hide in long grass. |
| `immuneArrows` | `bool` | read/write | Arrows and bolts cause no damage or impact reaction. |
| `immuneFire` | `bool` | read/write | Fire attacks and fiery effects cause no damage or impact reaction. |
| `index` | `int` | read-only | The object's slot in its verification table. For the id-addressed types (Faction, Region) this is the id itself. |
| `infiniteAmmo` | `bool` | read/write | Never runs out of missiles. |
| `infoImage` | `string` | read/write | Unit information image name. |
| `infoPicDir` | `string?` | read/write | Directory the information image is looked up in. Medieval II only; infoPath() already applies it. |
| `lifeSteal` | `bool` | read/write | Soldiers with lifesteal regain 1 lost HP per enemy soldier killed, capped at the killer's starting health. |
| `mass` | `float` | read/write | Soldier mass; drives shoving and knockback. |
| `mercenary` | `bool` | read/write | Hired from a pool rather than recruited. |
| `monsterEffect` | `int` | read/write | Explicit signed attack bonus against monsters. Defaults to zero. |
| `monsterProfile` | `string` | read/write | Creature body profile in descr_monsters.txt. |
| `morale` | `int` | read/write | Flat morale bonus. |
| `mount` | `Mount?` | read-only | The descr_mount record this unit rides, or null when it rides none. The record is shared: every unit type naming the same mount sees the same object, so a write through it changes them all. `mountName` is the same thing by name. |
| `mountName` | `string` | read/write | The descr_mount record this cavalry rides, by name. |
| `moveSpeedModifier` | `float` | read/write | Battle movement multiplier; 1.0 is unmodified. |
| `name` | `string` | read/write | The record's export_descr_unit name. Renaming is refused when the new name is taken; the record index never moves, because saves hold it. |
| `noCustom` | `bool` | read/write | Barred from custom and multiplayer battles. |
| `noScale` | `bool` | read/write | Ignores the unit-size multiplier. |
| `officerCount` | `int` | read-only | How many officers the unit has. |
| `peasant` | `bool` | read/write | Counts as peasantry for population and order. |
| `primaryAnim` | `string?` | read-only | Primary-weapon skeleton of the bound battle model. Null in Rome. |
| `radius` | `float` | read/write | Soldier collision radius. Close-formation spacing is derived from it. The engine calls it the unit's `width`. |
| `recruitCost` | `int` | read/write | Recruitment cost in denarii. |
| `recruitPoints` | `int` | read/write | Recruitment points the unit costs to raise. |
| `recruitPriorityOffset` | `int` | read/write | Campaign AI recruitment bias. |
| `resistanceProjectiles` | `bool` | read/write | Adds 10 effective armour against arrows and bolts. |
| `roughPowerPerMan` | `float` | read/write | The engine's rough combat power per man. Derived; a write biases the campaign AI until the next recalculation. |
| `roughPowerTotal` | `float` | read/write | Rough combat power for the whole unit. |
| `sandModifier` | `int` | read/write | Combat modifier on sand. |
| `scrubModifier` | `int` | read/write | Combat modifier on scrubland. |
| `seaFaring` | `bool` | read/write | Travels by sea without a ship. |
| `secondaryAnim` | `string?` | read-only | Secondary-weapon skeleton. Null in Rome. |
| `shielded` | `bool` | read/write | Adds 5 effective shield defence against ranged attacks. |
| `shortDescription` | `string` | read/write | The one-line tooltip description. |
| `singleEntity` | `bool` | read/write | Lone hero: the soldier count is the total. |
| `slave` | `bool` | read/write | Spawns in revolts where it can be recruited. |
| `slightlyHardy` | `bool` | read/write | Legacy stamina level 1. |
| `snowModifier` | `int` | read/write | Combat modifier in snow. |
| `soldierCount` | `int` | read/write | Men in a normal-size unit, before the size multiplier. |
| `soldierModel` | `string` | read/write | The battle model the soldiers use. Setting it re-binds the model and is refused mid-battle. |
| `training` | `int` | read/write | UNIT_TRAINING. |
| `trueCost` | `int` | read/write | Custom-battle price and the engine's combat-worth measure. |
| `unitClass` | `int` | read/write | UNIT_CLASS: light, heavy, missile, skirmish, spearmen. |
| `upkeep` | `int` | read/write | Per-turn upkeep. |
| `valid` | `bool` | read-only | True while the object this reference names is still alive. Every other member of a dead reference reads null; reading one is never an error. |
| `voiceType` | `int` | read/write | Which voice set the unit speaks with. |
| `weaponUpgradeCost` | `int` | read/write | Cost of one weapon upgrade. |

## Methods

### ammo

```
UnitType.ammo(slot: int) -> int?
```

Missiles carried per man for one weapon slot.

| Parameter | Type | Description |
| --- | --- | --- |
| `slot` | `int` |  |

**Returns** `int?`

### armour

```
UnitType.armour(slot: int) -> int?
```

The armour value of one defence block.

| Parameter | Type | Description |
| --- | --- | --- |
| `slot` | `int` | 0 soldier, 1 engine, 2 mount, 3 animal. |

**Returns** `int?`

### armourLevel

```
UnitType.armourLevel(tier: int) -> int
```

The armour value at which a tier takes over; -1 out of range.

| Parameter | Type | Description |
| --- | --- | --- |
| `tier` | `int` |  |

**Returns** `int`

### armourModel

```
UnitType.armourModel(tier: int) -> string
```

The battle model a tier uses; empty out of range.

| Parameter | Type | Description |
| --- | --- | --- |
| `tier` | `int` |  |

**Returns** `string`

### armourTierCount

```
UnitType.armourTierCount() -> int
```

How many armour upgrade tiers the record declares.

**Returns** `int`

### attack

```
UnitType.attack(slot: int) -> int?
```

The attack value of one weapon slot.

| Parameter | Type | Description |
| --- | --- | --- |
| `slot` | `int` | 0 primary, 1 secondary, 2 engine secondary, 3 engine, 4 mount, 5 animal. |

**Returns** `int?` — Null when the slot does not exist in this port.

### attackFlag

```
UnitType.attackFlag(slot: int, flag: int) -> bool?
```

One boolean property of a weapon slot. `isMissile` and `isArmourPiercing` are the same two flags spelled out; this reaches all fourteen, including the `valid` bit the engine's own stat display tests before it reads the engine, mount or animal block, and `precursor`, without which a javelin unit reads as pure melee.

| Parameter | Type | Description |
| --- | --- | --- |
| `slot` | `int` | Enum.AttackSlot: 0 primary, 1 secondary, 2 engine secondary, 3 engine, 4 mount, 5 animal. |
| `flag` | `int` | Enum.AttackFlag. |

**Returns** `bool?` — Null when the slot or the flag does not exist in this port. False means the slot exists and does not carry the flag.

### cardPath

```
UnitType.cardPath(factionName: string) -> string
```

The unit card's resolved file path for a faction, or empty when nothing resolves. The engine does the whole lookup - the record's own card dir, then the faction directory, then all / mercs - so script never has to guess at it.

| Parameter | Type | Description |
| --- | --- | --- |
| `factionName` | `string` |  |

**Returns** `string`

### charge

```
UnitType.charge(slot: int) -> int?
```

The charge bonus of one weapon slot.

| Parameter | Type | Description |
| --- | --- | --- |
| `slot` | `int` |  |

**Returns** `int?`

### defence

```
UnitType.defence(slot: int) -> int?
```

The parry / defence skill of one defence block.

| Parameter | Type | Description |
| --- | --- | --- |
| `slot` | `int` |  |

**Returns** `int?`

### hasAttribute

```
UnitType.hasAttribute(attribute: string) -> bool
```

Whether the record carries an export_descr_unit attribute, by keyword.

| Parameter | Type | Description |
| --- | --- | --- |
| `attribute` | `string` |  |

**Returns** `bool`

### hasEraOwnership

```
UnitType.hasEraOwnership(era: int, factionId: int) -> bool
```

Whether a faction may field this type in an availability period (0-3). Rome has no periods and answers with the flat ownership.

| Parameter | Type | Description |
| --- | --- | --- |
| `era` | `int` |  |
| `factionId` | `int` |  |

**Returns** `bool`

### hasOwnership

```
UnitType.hasOwnership(factionId: int) -> bool
```

Whether a faction may field this type.

| Parameter | Type | Description |
| --- | --- | --- |
| `factionId` | `int` |  |

**Returns** `bool`

### hasProjectile

```
UnitType.hasProjectile(slot: int) -> bool
```

Whether a weapon slot fires a projectile at all. False for a melee slot, and for a slot this port does not have.

| Parameter | Type | Description |
| --- | --- | --- |
| `slot` | `int` | 0 primary, 1 secondary, 2 engine secondary, 3 engine, 4 mount, 5 animal. |

**Returns** `bool`

### infoPath

```
UnitType.infoPath(factionName: string) -> string
```

As cardPath, for the larger unit information image.

| Parameter | Type | Description |
| --- | --- | --- |
| `factionName` | `string` |  |

**Returns** `string`

### isArmourPiercing

```
UnitType.isArmourPiercing(slot: int) -> bool?
```

Whether a weapon slot halves the target's armour.

| Parameter | Type | Description |
| --- | --- | --- |
| `slot` | `int` |  |

**Returns** `bool?`

### isMissile

```
UnitType.isMissile(slot: int) -> bool?
```

Whether a weapon slot is a ranged weapon.

| Parameter | Type | Description |
| --- | --- | --- |
| `slot` | `int` |  |

**Returns** `bool?`

### isValid

```
UnitType.isValid() -> bool
```

The `valid` property, for callers who prefer a call.

**Returns** `bool` — True while the object is still alive.

### projectileAccuracy

```
UnitType.projectileAccuracy(slot: int) -> float?
```

Accuracy scaler against troops. 1.0 is the descr_projectile default.

| Parameter | Type | Description |
| --- | --- | --- |
| `slot` | `int` |  |

**Returns** `float?`

### projectileAccuracyVsBuildings

```
UnitType.projectileAccuracyVsBuildings(slot: int) -> float?
```

Accuracy scaler against buildings.

| Parameter | Type | Description |
| --- | --- | --- |
| `slot` | `int` |  |

**Returns** `float?`

### projectileAccuracyVsTowers

```
UnitType.projectileAccuracyVsTowers(slot: int) -> float?
```

Accuracy scaler against towers. Medieval II only - Rome's projectile record has no separate tower scaler and reads null there.

| Parameter | Type | Description |
| --- | --- | --- |
| `slot` | `int` |  |

**Returns** `float?`

### projectileAffectedByRain

```
UnitType.projectileAffectedByRain(slot: int) -> bool?
```

Rain suppresses this projectile - gunpowder and fire arrows.

| Parameter | Type | Description |
| --- | --- | --- |
| `slot` | `int` |  |

**Returns** `bool?`

### projectileBodyPiercing

```
UnitType.projectileBodyPiercing(slot: int) -> bool?
```

The projectile punches through a man and carries on. Medieval II only; null in Rome.

| Parameter | Type | Description |
| --- | --- | --- |
| `slot` | `int` |  |

**Returns** `bool?`

### projectileDamage

```
UnitType.projectileDamage(slot: int) -> int?
```

descr_projectile's `damage`: the damage dealt to BUILDINGS, not to men.

| Parameter | Type | Description |
| --- | --- | --- |
| `slot` | `int` |  |

**Returns** `int?`

### projectileDamageToTroops

```
UnitType.projectileDamageToTroops(slot: int) -> int?
```

Hit points removed from a soldier the projectile lands on.

| Parameter | Type | Description |
| --- | --- | --- |
| `slot` | `int` |  |

**Returns** `int?`

### projectileFiery

```
UnitType.projectileFiery(slot: int) -> bool?
```

The projectile burns: sets things alight and frightens horses.

| Parameter | Type | Description |
| --- | --- | --- |
| `slot` | `int` |  |

**Returns** `bool?`

### projectileName

```
UnitType.projectileName(slot: int) -> string?
```

The descr_projectile name the slot fires. Read-only: the name is the key the projectile database and every other unit's weapon resolve through, so moving it would unhook them.

| Parameter | Type | Description |
| --- | --- | --- |
| `slot` | `int` |  |

**Returns** `string?` — Null for a melee slot.

### range

```
UnitType.range(slot: int) -> int?
```

Maximum range in metres of one weapon slot.

| Parameter | Type | Description |
| --- | --- | --- |
| `slot` | `int` |  |

**Returns** `int?`

### setAmmo

```
UnitType.setAmmo(slot: int, value: int) -> bool
```

Set the ammunition of one weapon slot.

| Parameter | Type | Description |
| --- | --- | --- |
| `slot` | `int` |  |
| `value` | `int` |  |

**Returns** `bool`

### setArmour

```
UnitType.setArmour(slot: int, value: int) -> bool
```

Set the armour value of one defence block.

| Parameter | Type | Description |
| --- | --- | --- |
| `slot` | `int` |  |
| `value` | `int` |  |

**Returns** `bool`

### setArmourLevel

```
UnitType.setArmourLevel(tier: int, level: int) -> bool
```

Set the armour value at which a tier takes over.

| Parameter | Type | Description |
| --- | --- | --- |
| `tier` | `int` |  |
| `level` | `int` |  |

**Returns** `bool`

### setArmourModel

```
UnitType.setArmourModel(tier: int, model: string) -> bool
```

Set the battle model a tier uses. Collapses the tier to that one model, and is refused mid-battle.

| Parameter | Type | Description |
| --- | --- | --- |
| `tier` | `int` |  |
| `model` | `string` |  |

**Returns** `bool`

### setArmourPiercing

```
UnitType.setArmourPiercing(slot: int, on: bool) -> bool
```

Set the armour-piercing flag.

| Parameter | Type | Description |
| --- | --- | --- |
| `slot` | `int` |  |
| `on` | `bool` |  |

**Returns** `bool`

### setAttack

```
UnitType.setAttack(slot: int, value: int) -> bool
```

Set the attack value of one weapon slot. The staged slot the loader routes from is written too, so the value survives the recalculation the write triggers.

| Parameter | Type | Description |
| --- | --- | --- |
| `slot` | `int` |  |
| `value` | `int` |  |

**Returns** `bool`

### setAttackFlag

```
UnitType.setAttackFlag(slot: int, flag: int, on: bool) -> bool
```

Set one boolean property of a weapon slot. Writing `valid` desyncs the engine's own stat routing, which derives it - leave that one alone.

| Parameter | Type | Description |
| --- | --- | --- |
| `slot` | `int` | Enum.AttackSlot. |
| `flag` | `int` | Enum.AttackFlag. |
| `on` | `bool` |  |

**Returns** `bool`

### setCharge

```
UnitType.setCharge(slot: int, value: int) -> bool
```

Set the charge bonus of one weapon slot.

| Parameter | Type | Description |
| --- | --- | --- |
| `slot` | `int` |  |
| `value` | `int` |  |

**Returns** `bool`

### setDefence

```
UnitType.setDefence(slot: int, value: int) -> bool
```

Set the defence skill.

| Parameter | Type | Description |
| --- | --- | --- |
| `slot` | `int` |  |
| `value` | `int` |  |

**Returns** `bool`

### setEraOwnership

```
UnitType.setEraOwnership(era: int, factionId: int, owned: bool) -> bool
```

Grant or revoke period ownership. Medieval II only.

| Parameter | Type | Description |
| --- | --- | --- |
| `era` | `int` |  |
| `factionId` | `int` |  |
| `owned` | `bool` |  |

**Returns** `bool`

### setMissile

```
UnitType.setMissile(slot: int, on: bool) -> bool
```

Make a weapon slot ranged or melee.

| Parameter | Type | Description |
| --- | --- | --- |
| `slot` | `int` |  |
| `on` | `bool` |  |

**Returns** `bool`

### setOwnership

```
UnitType.setOwnership(factionId: int, owned: bool) -> bool
```

Grant or revoke a faction's ownership. Edits the ownership token list, which is what the faction bitmask is folded from, so the change survives a recalculation. Existing recruitment pools are game state and are not purged.

| Parameter | Type | Description |
| --- | --- | --- |
| `factionId` | `int` |  |
| `owned` | `bool` |  |

**Returns** `bool`

### setProjectileAccuracy

```
UnitType.setProjectileAccuracy(slot: int, value: float) -> bool
```

Set the accuracy scaler against troops. The record is shared by every unit whose weapon names this projectile.

| Parameter | Type | Description |
| --- | --- | --- |
| `slot` | `int` |  |
| `value` | `float` |  |

**Returns** `bool`

### setProjectileAccuracyVsBuildings

```
UnitType.setProjectileAccuracyVsBuildings(slot: int, value: float) -> bool
```

Set the accuracy scaler against buildings.

| Parameter | Type | Description |
| --- | --- | --- |
| `slot` | `int` |  |
| `value` | `float` |  |

**Returns** `bool`

### setProjectileAccuracyVsTowers

```
UnitType.setProjectileAccuracyVsTowers(slot: int, value: float) -> bool
```

Set the accuracy scaler against towers. Medieval II only.

| Parameter | Type | Description |
| --- | --- | --- |
| `slot` | `int` |  |
| `value` | `float` |  |

**Returns** `bool`

### setProjectileAffectedByRain

```
UnitType.setProjectileAffectedByRain(slot: int, on: bool) -> bool
```

Set whether rain suppresses this projectile.

| Parameter | Type | Description |
| --- | --- | --- |
| `slot` | `int` |  |
| `on` | `bool` |  |

**Returns** `bool`

### setProjectileBodyPiercing

```
UnitType.setProjectileBodyPiercing(slot: int, on: bool) -> bool
```

Set the body-piercing flag. Medieval II only.

| Parameter | Type | Description |
| --- | --- | --- |
| `slot` | `int` |  |
| `on` | `bool` |  |

**Returns** `bool`

### setProjectileDamage

```
UnitType.setProjectileDamage(slot: int, value: int) -> bool
```

Set the damage dealt to buildings.

| Parameter | Type | Description |
| --- | --- | --- |
| `slot` | `int` |  |
| `value` | `int` |  |

**Returns** `bool`

### setProjectileDamageToTroops

```
UnitType.setProjectileDamageToTroops(slot: int, value: int) -> bool
```

Set the damage dealt to men.

| Parameter | Type | Description |
| --- | --- | --- |
| `slot` | `int` |  |
| `value` | `int` |  |

**Returns** `bool`

### setProjectileFiery

```
UnitType.setProjectileFiery(slot: int, on: bool) -> bool
```

Set the fiery flag.

| Parameter | Type | Description |
| --- | --- | --- |
| `slot` | `int` |  |
| `on` | `bool` |  |

**Returns** `bool`

### setProjectileFrom

```
UnitType.setProjectileFrom(slot: int, sourceSlot: int) -> bool
```

Point one weapon slot at the projectile another slot fires. Assigning by name is not possible: a script has no way to name a descr_projectile record that is not already somebody's weapon.

| Parameter | Type | Description |
| --- | --- | --- |
| `slot` | `int` | The slot to change. |
| `sourceSlot` | `int` | The slot whose projectile to copy. |

**Returns** `bool` — False when either slot is invalid or the source has no projectile.

### setRange

```
UnitType.setRange(slot: int, value: int) -> bool
```

Set the range of one weapon slot, in whole metres. 0 to 1023 (0 to 511 on Rome); 0 is what a melee slot carries. Pulls the slot's minimum range down with it when that would otherwise end up above the maximum.

| Parameter | Type | Description |
| --- | --- | --- |
| `slot` | `int` |  |
| `value` | `int` |  |

**Returns** `bool`

### setShield

```
UnitType.setShield(slot: int, value: int) -> bool
```

Set the shield value.

| Parameter | Type | Description |
| --- | --- | --- |
| `slot` | `int` |  |
| `value` | `int` |  |

**Returns** `bool`

### setSoldierModel

```
UnitType.setSoldierModel(model: string) -> bool
```

Set the soldiers' battle model, name and binding together. Refused mid-battle.

| Parameter | Type | Description |
| --- | --- | --- |
| `model` | `string` |  |

**Returns** `bool`

### setSpearBonus

```
UnitType.setSpearBonus(slot: int, value: int) -> bool
```

Set the anti-cavalry bonus.

| Parameter | Type | Description |
| --- | --- | --- |
| `slot` | `int` |  |
| `value` | `int` |  |

**Returns** `bool`

### shield

```
UnitType.shield(slot: int) -> int?
```

The shield value of one defence block.

| Parameter | Type | Description |
| --- | --- | --- |
| `slot` | `int` |  |

**Returns** `int?`

### spearBonus

```
UnitType.spearBonus(slot: int) -> int?
```

The anti-cavalry bonus of one weapon slot, as the single 0-12 number it is.

| Parameter | Type | Description |
| --- | --- | --- |
| `slot` | `int` |  |

**Returns** `int?`

