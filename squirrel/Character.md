# Character

*Squirrel (house API) · type*

A character standing on the campaign map. Dead characters, wives, children and off-map characters have only a CharacterRecord, which this reaches through `record`.

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `actionState` | `int` | read/write | The action the character is currently set to perform. |
| `army` | `Army` | read/write | The stack this character COMMANDS. Writing attaches it as that stack's general; writing null detaches. |
| `blockedPort` | `Port?` | read/write | The port this admiral is blockading. The blockade lives on his fleet, so this is the same field `Army.blockedPort` is; writing starts or lifts it. |
| `bodyguard` | `Unit` | read-only | The bodyguard unit. |
| `crusade` | `Crusade` | read-only | The crusade this character has joined, or null. Medieval II only. A character on a JIHAD reads null here and non-null on `jihad`: the engine hangs both off one pointer, so the two properties test the type. |
| `crusadeJoinTurn` | `int` | read-only | The turn the character joined. Medieval II only. |
| `crusadeNoProgressThisTurn` | `bool` | read-only | Whether no progress was made this turn. Medieval II only. |
| `crusadeNoProgressTurns` | `int` | read-only | Turns without progress towards the target. Medieval II only. |
| `crusadeTargetDistance` | `float` | read-only | Tiles to the crusade target, computed now. Medieval II only. |
| `crusadeType` | `int` | read-only | 0 none, 1 crusade, -1 jihad. Medieval II only. |
| `dockedPort` | `Port?` | read-only | The port this admiral is docked in, or null. Read-only: the engine derives it from the dock in the character's own tile. |
| `faction` | `Faction` | read-only | The faction this character belongs to. |
| `fort` | `Fort` | read-only | The fort on this character's tile, or null. |
| `generation` | `int` | read-only | The slot's reuse counter; 0 for the id-addressed types. Together with index it is the reference's whole identity, and it is what makes a stale reference detectable after the slot is handed to a different object. |
| `hasPlague` | `bool` | read/write | Whether the character carries the plague. Writing true infects it properly (flag and duration); it cannot be cured by writing false. |
| `heroAbility` | `string` | read/write | The descr_hero_abilities entry, or "". Medieval II only. |
| `inEnemyTerritory` | `bool` | read-only | Whether the character stands in a region owned by someone it is at war with. Asked of the map live - the stored flag on the character is written once at creation and never updated, in both games. |
| `inEnemyZoc` | `bool` | read/write | Whether the character entered an enemy zone of control this turn and therefore cannot leave it again. |
| `index` | `int` | read-only | The object's slot in its verification table. For the id-addressed types (Faction, Region) this is the id itself. |
| `infiniteMovementPoints` | `bool` | read/write | Stop this character spending movement points. The read always returns false - the engine keeps no getter for the flag. |
| `jihad` | `Jihad` | read-only | The jihad this character has joined, or null. Medieval II only. |
| `markedForDeath` | `bool` | read/write | Whether this character is queued to die on the next faction sweep - the way to tell someone died before the engine caught up. Writing true is what `kill` does. |
| `movementPoints` | `float` | read/write | The movement points actually available for a step - the minimum over the character and everything travelling with it. Writing sets the character's pool and mirrors it onto the bodyguard. |
| `movementPointsModifier` | `float` | read-only | The bonus movement from traits, ancillaries and the crusade multiplier. Write `record.movementPointsBonus` to change it. |
| `movementPointsPerTurn` | `float` | read-only | How much this character gets at the start of a turn. |
| `movementPointsPerTurnWithArmy` | `float` | read-only | The per-turn maximum including the stack. |
| `movementPointsWithArmy` | `float` | read-only | The pool including the stack. Recomputed after every action. |
| `ownMovementPoints` | `float` | read/write | The character's own remaining pool. |
| `populationConverted` | `int` | read/write | How much population this priest converted last turn. Medieval II only. |
| `record` | `CharacterRecord` | read-only | The persistent record behind this character. |
| `regionId` | `int` | read-only | The region the character's tile is in. |
| `religionShift` | `float` | read-only | How far the region's religion has shifted since this character entered it, 0 to 1. Medieval II only. |
| `sedentaryTurns` | `int` | read-only | Consecutive turns without moving. |
| `settlement` | `Settlement` | read-only | The settlement on this character's tile, or null. A besieger sees the settlement it is besieging. |
| `turnsIdle` | `int` | read-only | Turns idle. Medieval II only; 0 in Rome. |
| `turnsInRegion` | `int` | read-only | Turns spent in the current region. Medieval II only. |
| `turnsWithArmy` | `int` | read-only | Turns an auxiliary character has travelled with its stack. Medieval II only. |
| `typeId` | `int` | read/write | The character type. Writing it re-points the character at a different descr_character row, which also swaps the strategy models, the portraits and the permitted actions. Compare against the enum table - the numbers differ between the two games. |
| `typeName` | `string` | read-only | The character type as spelled in descr_character. |
| `valid` | `bool` | read-only | True while the object this reference names is still alive. Every other member of a dead reference reads null; reading one is never an error. |
| `visitingArmy` | `Army` | read/write | The stack this character travels WITH. Writing registers it in that stack's travelling-character list. |
| `x` | `int` | read-only | Tile X. Immutable - use `relocate`, which also relinks the per-tile object lists and redoes the fog of war. |
| `y` | `int` | read-only | Tile Y. Immutable - use `relocate`. |

## Methods

### canMove

```
Character.canMove() -> bool
```

Whether this character could step off its tile at all: it has movement points, it is not locked in a zone of control, and a neighbour is passable and affordable.

**Returns** `bool`

### createArmy

```
Character.createArmy() -> Army?
```

Give this character an army to command. A general who already commands one gets that stack back - creating a second would strand the first. A general garrisoned in a settlement or fort, or riding in another general's army, gets that stack: his bodyguard lives there.

**Returns** `Army?` — The army, or null when the character has no faction.

### createFort

```
Character.createFort() -> Fort?
```

Build a fort on this character's tile. The character must command a stack; the faction pays the culture's fort cost.

**Returns** `Fort?` — the new fort, or null.

### isCrusading

```
Character.isCrusading() -> bool
```

Whether the character is on a crusade or a jihad. Medieval II only.

**Returns** `bool`

### isGeneral

```
Character.isGeneral() -> bool
```

Whether this is a named character or a general - the two types that can command a land army.

**Returns** `bool`

### isValid

```
Character.isValid() -> bool
```

The `valid` property, for callers who prefer a call.

**Returns** `bool` — True while the object is still alive.

### joinCrusade

```
Character.joinCrusade() -> bool
```

Join the running crusade: ends hostilities with the other crusading factions and applies the movement bonus, as the UI button does. Medieval II only.

**Returns** `bool` — false when no crusade has been called.

### joinJihad

```
Character.joinJihad() -> bool
```

Join the running jihad. Medieval II only.

**Returns** `bool`

### kill

```
Character.kill() -> bool
```

Kill this character. The obituary is written and the death queued; the engine plays the animation, fires the death event and frees the object on the next faction sweep - the same thing the campaign script's kill_character does. The character is NOT gone the instant this returns; test `markedForDeath`.

**Returns** `bool` — always true.

### leaveCrusade

```
Character.leaveCrusade(triggerEvent: bool) -> bool
```

Abandon the crusade. Medieval II only.

| Parameter | Type | Description |
| --- | --- | --- |
| `triggerEvent` | `bool` | fire the event trigger. |

**Returns** `bool`

### leaveJihad

```
Character.leaveJihad(triggerEvent: bool) -> bool
```

Abandon the jihad. Medieval II only.

| Parameter | Type | Description |
| --- | --- | --- |
| `triggerEvent` | `bool` |  |

**Returns** `bool`

### moveTo

```
Character.moveTo(x: int, y: int) -> bool
```

Issue a normal move order. ISSUE-AND-RETURN: the character walks over the following frames and this does not wait for it.

| Parameter | Type | Description |
| --- | --- | --- |
| `x` | `int` |  |
| `y` | `int` |  |

**Returns** `bool` — whether the order was accepted, NOT whether it arrived.

### movementExtents

```
Character.movementExtents(searchType: int, turns: int) -> MovementExtents?
```

Everywhere this character can walk. ⚠ Runs the pathfinder: the work grows roughly with the square of `turns`, so ask for the smallest budget that answers your question. The answer is cached per character until it moves.

| Parameter | Type | Description |
| --- | --- | --- |
| `searchType` | `int` | which zone-of-control rules to path under. |
| `turns` | `int` | how many turns of movement to explore. |

**Returns** `MovementExtents?` — null outside a campaign, and for a searchType or turn count out of range.

### orderAcquire

```
Character.orderAcquire(target: Character) -> bool
```

Issue a merchant's acquire order. Medieval II only.

| Parameter | Type | Description |
| --- | --- | --- |
| `target` | `Character` |  |

**Returns** `bool`

### orderAssassinate

```
Character.orderAssassinate(target: Character) -> bool
```

Issue an assassination order.

| Parameter | Type | Description |
| --- | --- | --- |
| `target` | `Character` |  |

**Returns** `bool` — whether the order was accepted.

### orderBribe

```
Character.orderBribe(target: Character) -> bool
```

Issue a bribe order against a character.

| Parameter | Type | Description |
| --- | --- | --- |
| `target` | `Character` |  |

**Returns** `bool`

### orderBribeFort

```
Character.orderBribeFort(target: Fort) -> bool
```

Issue a bribe order against a fort.

| Parameter | Type | Description |
| --- | --- | --- |
| `target` | `Fort` |  |

**Returns** `bool`

### orderBribeSettlement

```
Character.orderBribeSettlement(target: Settlement) -> bool
```

Issue a bribe order against a settlement.

| Parameter | Type | Description |
| --- | --- | --- |
| `target` | `Settlement` |  |

**Returns** `bool`

### orderDenounce

```
Character.orderDenounce(target: Character) -> bool
```

Issue an inquisitor's denounce order. Medieval II only.

| Parameter | Type | Description |
| --- | --- | --- |
| `target` | `Character` |  |

**Returns** `bool`

### orderDiplomacy

```
Character.orderDiplomacy(target: Character) -> bool
```

Issue a diplomacy order against a character.

| Parameter | Type | Description |
| --- | --- | --- |
| `target` | `Character` |  |

**Returns** `bool` — whether the order was accepted.

### orderDiplomacyOnFort

```
Character.orderDiplomacyOnFort(target: Fort) -> bool
```

Issue a diplomacy order against a fort.

| Parameter | Type | Description |
| --- | --- | --- |
| `target` | `Fort` |  |

**Returns** `bool`

### orderDiplomacyOnSettlement

```
Character.orderDiplomacyOnSettlement(target: Settlement) -> bool
```

Issue a diplomacy order against a settlement.

| Parameter | Type | Description |
| --- | --- | --- |
| `target` | `Settlement` |  |

**Returns** `bool`

### orderMarry

```
Character.orderMarry(target: Character) -> bool
```

Issue a princess's marriage proposal. Medieval II only.

| Parameter | Type | Description |
| --- | --- | --- |
| `target` | `Character` | must be a family member. |

**Returns** `bool`

### orderSabotageBuilding

```
Character.orderSabotageBuilding(target: Building) -> bool
```

Issue a sabotage order against one building.

| Parameter | Type | Description |
| --- | --- | --- |
| `target` | `Building` |  |

**Returns** `bool`

### orderSabotageSettlement

```
Character.orderSabotageSettlement(target: Settlement) -> bool
```

Issue a sabotage order against a settlement - the engine picks the building.

| Parameter | Type | Description |
| --- | --- | --- |
| `target` | `Settlement` |  |

**Returns** `bool`

### orderSpy

```
Character.orderSpy(target: Character) -> bool
```

Issue a spy order against a character.

| Parameter | Type | Description |
| --- | --- | --- |
| `target` | `Character` |  |

**Returns** `bool`

### orderSpyOnFort

```
Character.orderSpyOnFort(target: Fort) -> bool
```

Issue a spy order against a fort.

| Parameter | Type | Description |
| --- | --- | --- |
| `target` | `Fort` |  |

**Returns** `bool`

### orderSpyOnSettlement

```
Character.orderSpyOnSettlement(target: Settlement) -> bool
```

Issue a spy order against a settlement.

| Parameter | Type | Description |
| --- | --- | --- |
| `target` | `Settlement` |  |

**Returns** `bool`

### relocate

```
Character.relocate(x: int, y: int) -> bool
```

Put the character on a tile immediately - no order, no path, no movement points. Travelling characters and a transported army's general come along. When the tile will not take this character the nearest one that will is used, searched outward up to five tiles. Refused for a character inside a settlement.

| Parameter | Type | Description |
| --- | --- | --- |
| `x` | `int` |  |
| `y` | `int` |  |

**Returns** `bool` — false when the tile is off the map, the character is in a settlement, or nothing within five tiles will take it.

### sendOffMap

```
Character.sendOffMap() -> bool
```

Send this character off the map, keeping its record so it can come back. Medieval II only. Give the character a label first or you will not find it again.

**Returns** `bool`

### setBodyguard

```
Character.setBodyguard(unit: Unit) -> bool
```

Give a bodyguard to a character that does not have one - typically right after creating it. Replacing a live bodyguard is the engine's own swap, which creates the replacement itself.

| Parameter | Type | Description |
| --- | --- | --- |
| `unit` | `Unit` |  |

**Returns** `bool` — false when the character already has one.

### setStratModel

```
Character.setStratModel(model: string) -> bool
```

Override this character's strategy-map model, saved with the campaign. Both games. Pass an empty string to go back to the default for the character's type and faction; a name descr_model_strat.txt does not define falls back to that default rather than making the character invisible.

| Parameter | Type | Description |
| --- | --- | --- |
| `model` | `string` | a descr_model_strat.txt strat model name. |

**Returns** `bool` — always true.

### switchFaction

```
Character.switchFaction(faction: Faction, keepArmy: bool, keepBodyguard: bool) -> bool
```

Move this character to another faction. Medieval II kills priests crossing a religion and princesses outright rather than transferring them - the engine's own rule.

| Parameter | Type | Description |
| --- | --- | --- |
| `faction` | `Faction` |  |
| `keepArmy` | `bool` | keep the commanded stack. Ignored in Rome. |
| `keepBodyguard` | `bool` | accepted and ignored - the bodyguard always follows. |

**Returns** `bool` — false for a null or unchanged faction.

