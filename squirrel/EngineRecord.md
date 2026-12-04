# EngineRecord

*Squirrel (house API) · type*

One row of descr_engines: a ram, a ladder, a siege tower, a catapult. Shared by every engine of that kind on the field and by the AI's planning, so it is read-only throughout.

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `armourIndex` | `int` | read-only | Its armour's index in the rules database. |
| `arrowGeneratorCount` | `int` | read-only | How many fixed arrow ports it has - a siege tower's shooting positions. |
| `attack` | `int` | read-only | The attack the engine itself makes: a ram's impact, a sap's dig. 0 for an engine that only carries men. ⚠ An artillery piece's SHOT is not here - the crewing unit's record carries it. |
| `chargeBonus` | `int` | read-only | The extra attack it lands on the first contact. |
| `classId` | `int` | read-only | Which class of engine this is. The same number `SiegeEngine.type` reports. |
| `damageType` | `int` | read-only | What kind of damage it does. |
| `dockDistance` | `float` | read-only | How far short of the wall the crew stops to prepare the assault. |
| `flammable` | `bool` | read-only | Whether it can catch fire at all. |
| `generation` | `int` | read-only | The slot's reuse counter; 0 for the id-addressed types. Together with index it is the reference's whole identity, and it is what makes a stale reference detectable after the slot is handed to a different object. |
| `height` | `float` | read-only | Total height, in metres. |
| `ignitionChance` | `float` | read-only | How readily it catches, once something sets about it. |
| `index` | `int` | read-only | The object's slot in its verification table. For the id-addressed types (Faction, Region) this is the id itself. |
| `isArmourPiercing` | `bool` | read-only | Whether it halves the armour of what it hits. |
| `isArtillery` | `bool` | read-only | Whether it shoots, as opposed to being pushed into something. |
| `isFire` | `bool` | read-only | Whether it sets fires and frightens horses. |
| `isMissileWeapon` | `bool` | read-only | Whether the engine's own attack is a ranged one. |
| `length` | `float` | read-only | Front to back, in metres. |
| `mass` | `float` | read-only | Its mass. What the pushing crew has to overcome. |
| `maxHealth` | `int` | read-only | The structural integrity a fresh engine of this kind starts with. |
| `missileRange` | `int` | read-only | An extra range limit on top of whatever it shoots, in metres. 0 for no limit of its own. |
| `mobDistance` | `float` | read-only | How far behind it the men who are not pushing wait. |
| `name` | `string` | read-only | The engine's name as written in descr_engines. |
| `radius` | `float` | read-only | Its collision radius in metres. |
| `surfaceOccupants` | `int?` | read-only | How many men may stand on it. Medieval II only; null in Rome. |
| `valid` | `bool` | read-only | True while the object this reference names is still alive. Every other member of a dead reference reads null; reading one is never an error. |
| `variant` | `int` | read-only | Which variant of that class, for the classes that come in more than one shape. |
| `visualRadius` | `float?` | read-only | The radius used to decide whether it is on screen. Medieval II only; null in Rome, which culls on `radius`. |
| `weaponIndex` | `int` | read-only | Its weapon's index in the rules database. |
| `weaponType` | `int` | read-only | Its weapon's type: melee, thrown, missile, siege. |
| `width` | `float` | read-only | Side to side, in metres. |

## Methods

### isValid

```
EngineRecord.isValid() -> bool
```

The `valid` property, for callers who prefer a call.

**Returns** `bool` — True while the object is still alive.

### usesCulture

```
EngineRecord.usesCulture(cultureId: int) -> bool
```

Whether one culture builds this engine.

| Parameter | Type | Description |
| --- | --- | --- |
| `cultureId` | `int` |  |

**Returns** `bool`

