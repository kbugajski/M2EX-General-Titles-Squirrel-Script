# Army

*Squirrel (house API) · type*

An army, navy or garrison stack. Held as a generation-counted handle, so a reference to a stack that has been destroyed reads as null.

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `armyBeingReinforced` | `Army?` | read/write | The army this one is reinforcing. Battle only. |
| `attackPrevented` | `bool` | read/write | Whether this stack is forbidden from starting a campaign battle, siege or blockade. Armies and fleets, player and AI alike. When true the stack cannot attack an army or fleet (a docked one too), move on an enemy settlement or fort, sally out of a besieged settlement, spring an ambush or blockade a port. It still fights when attacked. Setting it to true also lifts the siege or blockade the stack is running; setting it back to false does not restore them. Refused while the stack is in a campaign battle that is pending, being fought or being resolved - as a side, a reinforcement, or by besieging or blockading the place fought over. The player gets the no-action cursor, the campaign AI stops sending the stack on attack, siege, sally and blockade missions, and orders already under way - a multi-turn move, a script's attack, siege or blockade order - are refused when they would start. Inherited: a stack split off this one starts banned too. The cursor tooltip is the EMT_NO_ATTACK_SCRIPT key of expanded.txt (expanded_bi.txt on Rome), read when the tooltip shows: override it in the mod's text file, or rewrite it with scripting.setTextTable. Saved with the campaign. |
| `bannerBlue` | `int` | read/write | See bannerRed. |
| `bannerGreen` | `int` | read/write | See bannerRed. |
| `bannerRed` | `int` | read/write | Red channel of this stack's own banner colour, 0-255. Only drawn once usesOwnBannerColour is true. Saved with the campaign. |
| `battleAlliance` | `int` | read/write | Which side of the battle the stack is on. Battle only. |
| `battleFinished` | `bool` | read/write | Whether the stack's battle has just finished: set when the battle ends, cleared once the campaign map has resolved the stack's retreat, reform or destruction. |
| `battleOutcome` | `int` | read/write | How far post-battle resolution has got: 0 none, 1 engagement, 2 phase 1, 3 phase 2. Set to 1 when the stack joins a battle, advanced by the campaign map's post-battle resolution, back to 0 once that finishes. |
| `besiegedFort` | `Fort?` | read-only | The fort under siege. |
| `besiegedSettlement` | `Settlement?` | read-only | The settlement under siege. |
| `blockedPort` | `Port?` | read/write | The port this fleet is blockading. Writing a port starts the blockade and both sides of the relation are written; writing null lifts it. Refused when the fleet has no general or the port is already blockaded. |
| `canRecruitMercenaries` | `bool` | read-only | Whether this stack's general is one who may hire mercenaries at all. Campaign only. |
| `canRetreat` | `bool` | read/write | Whether the stack may retreat from a campaign battle. Campaign only. |
| `characterCount` | `int` | read/write | Travelling characters: agents and secondary generals, not the leader. Lowering it detaches them from the tail and leaves them on the map as free agents; raising it is refused, because a count carries no character. |
| `commandingArmy` | `Army?` | read/write | The army whose orders this AI stack follows. Medieval II only. Battle only. |
| `deadUnitCount` | `int` | read-only | Units that died or fled in the current battle. Zero on the campaign map. Battle only. |
| `faction` | `Faction?` | read/write | The owning faction. Writing moves the stack into the new owner's army list. |
| `generalCommandRadius` | `float` | read/write | The general's command radius, in metres, both ways round - the engine only stores the square, so this reads its root and squares what you write. `generalCommandRadiusSquared` is the stored value if you were going to square it again anyway. Written once when the battlefield general is built, so a written value holds for the rest of the battle. Battle only. |
| `generalCommandRadiusSquared` | `float` | read/write | The general's command radius squared - the number the engine actually keeps. See generalCommandRadius. Battle only. |
| `generalDeathTimer` | `int` | read/write | Ticks left on the recently-died-general window, -1 when he is alive. Counted down one per tick and stopped at 0, so a written value is the length of the window from here. The read also requires the general to be gone, so setting it on a live general changes nothing visible. Battle only. |
| `generalMoraleBonus` | `int` | read/write | The general's morale bonus to his troops, added straight to the morale of every unit inside the command radius. Written once when the battlefield general is built; the engine puts no bounds on it. Battle only. |
| `generalRoutTimer` | `int` | read/write | Ticks left on the recently-fled window. See generalDeathTimer - this one's read is the timer alone, so a write does show up on its own. Battle only. |
| `generation` | `int` | read-only | The slot's reuse counter; 0 for the id-addressed types. Together with index it is the reference's whole identity, and it is what makes a stale reference detectable after the slot is handed to a different object. |
| `hasGivenUp` | `bool` | read/write | Whether the stack has lost all hope. Writing true forces it - every unit routs with no rally and the resignation is filed with the battle stats. Writing false un-latches it and recomputes the strength the give-up zeroed; the engine re-evaluates from the next tick and re-latches if the stack is still routing. Battle only. |
| `inBattle` | `bool` | read-only | Whether the stack is in a battle right now. Read-only on purpose: the engine's mutators are the battle's own open/close pair, which allocate and free the stack's soldiers, and there is no point at which a script may run half of one. |
| `index` | `int` | read-only | The object's slot in its verification table. For the id-addressed types (Faction, Region) this is the id itself. |
| `isBlockadingPort` | `bool` | read-only | Whether this fleet is blockading a port. |
| `isHalfDestroyed` | `bool` | read/write | Whether the stack has lost half its men. Medieval II only; false in Rome, which also refuses the write. A latch: setting it suppresses the half-destroyed event trigger, clearing it re-arms both the check and the trigger. Battle only. |
| `isHovered` | `bool` | read-only | Whether the cursor is over this stack, taken from the character it is over (there is no army hover slot of its own) (placeholder). Campaign only. |
| `isNavy` | `bool` | read/write | Whether this stack is a fleet. |
| `isReinforcement` | `bool` | read/write | Whether it entered as a reinforcement. Battle only. |
| `isReinforcing` | `bool` | read/write | Whether the stack is drip-feeding its units into armyBeingReinforced, one per tick. The engine sets it once, when a drip-fed reinforcement joins, so a written value sticks for the rest of the battle. Turning it on is refused unless there is an army to reinforce and it belongs to the same faction. Battle only. |
| `isSelected` | `bool` | read-only | Whether this is the stack the player currently has selected, taken from the character the card manager has selected (placeholder). Campaign only. |
| `isTired` | `bool` | read/write | Whether every unit is at least tired. Medieval II only; Rome refuses the write. Not campaign fatigue, and not any soldier's actual fatigue - it is the latch that gates the army-tired event trigger. Battle only. |
| `laddersBuilt` | `int` | read/write | Ladders built on the campaign map. Writing sets the in-battle count too. |
| `laddersRemaining` | `int` | read/write | Ladders still standing in the battle. Reset from laddersBuilt at battle open. Battle only. |
| `leader` | `Character?` | read/write | The general, or null for an unled garrison stack. |
| `mercenariesAvailable` | `bool` | read-only | Is there a mercenary pool where this stack stands, with anything left in it? Campaign only. |
| `moraleBroken` | `bool` | read/write | Whether so few men are left that every unit takes a morale penalty. A latch: the engine's check returns immediately while it is set, so a written true is never overwritten and a written false re-arms the check for the next tick. Battle only. |
| `prebattleWithdraw` | `int` | read/write | Whether this stack may pull out of a campaign battle before it starts - an Enum.PrebattleWithdraw value: `engine` (0) leaves it to the engine's rules, `prevent` (1) forbids it, `allow` (2) permits it past the engine's fleet, ambush and action-point refusals - never out of a settlement or fort under siege, where it would only call the assault off, nor with no tile to retreat to. Players and AI alike, armies and fleets. On the prebattle scroll it greys out or lights up the Withdraw button of the stack the player commands, attacking or defending; Medieval's meet-enemy Flee button is hidden under `prevent`. A defending AI stack under `prevent` skips the weighing of odds that would have it run from a stronger attacker; under `allow` it still weighs them. Does not touch withdrawing from the battlefield once the battle runs - that is battleSideArmy.canWithdraw. Under `prevent` the greyed button's tooltip is the EMT_NO_WITHDRAW_SCRIPT key of expanded.txt (expanded_bi.txt on Rome), read when the tooltip shows: override it in the mod's text file, or rewrite it with scripting.setTextTable any time before the player hovers - a ScrollOpened handler for "prebattle_scroll" is early enough. Out-of-range writes are refused. Saved with the campaign. |
| `ramsBuilt` | `int` | read/write | Rams built. |
| `ramsRemaining` | `int` | read/write | Rams still standing. Battle only. |
| `rebelEntry` | `RebelFaction?` | read/write | The descr_rebel_factions entry a rebel army carries - its localised name is the "(Brigands)" the map shows. Null when the army is not rebel. |
| `reformPointX` | `float` | read/write | Where fleeing units head to reform. Battle only. |
| `reformPointY` | `float` | read/write | See reformPointX. Battle only. |
| `regionId` | `int` | read/write | The region the stack stands in. |
| `siege` | `Army?` | read-only | Non-null while this stack is besieging something - it hands back the stack itself, because the siege's members live on this class. |
| `siegeAssaults` | `int?` | read/write | Meant to be how many times the besieger has assaulted, but the counter is dead in both ports - saved and loaded, never incremented, never read. Reads 0 unless a script puts something there, which makes it per-siege scratch that survives a save. |
| `siegeCasualties` | `int?` | read/write | Casualties the besieger has taken. |
| `siegeFinished` | `bool?` | read/write | Whether the siege has ended. Setting it is how a script calls a siege off: the engine polls it once per turn and runs its own clean teardown. Clearing it before that poll cancels the request. Refused when the besieged settlement or fort is already gone, because the teardown needs it to report the outcome. |
| `siegeQueueCount` | `int?` | read/write | Items in the equipment build queue, 0-25. Writing a SMALLER number trims the queue from the end through the engine's own remover; writing a larger one is refused, because a new entry needs the kind of engine to build and a count does not carry one. |
| `siegeSoldiersAtStart` | `int?` | read/write | Men the besieger had when the siege began - what the surrender check divides by. Snapshotted once, so a written value holds for the whole siege. 0 is accepted because that surrender check is commented out in both ports. |
| `siegeTurns` | `int?` | read/write | Turns the siege has lasted, null when not besieging. End of turn adds one on top of whatever is stored, so a write moves the whole siege clock; sap-point durations are counted separately and do not move with it. |
| `strength` | `int` | read/write | Combat potential. Reads 0 once the stack has given up. Writable but short-lived: the engine recomputes it on every soldier-count change, so a written value holds until the next casualty. |
| `strengthAtStart` | `int` | read/write | What strength was when the battle opened. Snapshotted once, so a written value holds for the whole battle. It is the denominator the give-up and morale-broken comparisons measure the current strength against. Battle only. |
| `subFactionId` | `int` | read/write | The rebel sub-faction, for slave-faction stacks. |
| `supportOrder` | `int` | read/write | The stance an allied AI army is holding, as an Enum.SupportOrder value - what the native support-army pane's buttons set. -1 when this army is not a support army. The engine refuses aggressive and shootout during deployment; defensive it allows. Medieval II only. Battle only. |
| `supportingArmies` | `int` | read/write | How many armies support this one. Campaign only. |
| `tileX` | `int?` | read-only | The tile the stack stands on, null when it has none. |
| `tileY` | `int?` | read-only | See tileX. |
| `towersBuilt` | `int` | read/write | Siege towers built. |
| `towersRemaining` | `int` | read/write | Siege towers still standing. Battle only. |
| `transportedArmy` | `Army?` | read/write | The passengers this fleet carries. Writing null disembarks them. |
| `transportingNavy` | `Army?` | read/write | The fleet this army is aboard. Writing null disembarks. |
| `travellingAgents` | `int` | read-only | How many of the travelling characters are agents rather than generals - the count the native HUD lights its agents tab from. |
| `unitCount` | `int` | read/write | How many units are in the stack. Lowering it destroys units from the tail through the same path Unit.kill uses; raising it is refused, because a new unit needs a type - use createUnit. |
| `unitGroupCount` | `int` | read-only | Unit-group slots; zero outside a battle. Battle only. |
| `upkeepModifier` | `int` | read/write | The stack's wage adjustment, 0-100 percent. |
| `usesOwnBannerColour` | `bool` | read/write | Whether this stack draws its own banner colour instead of its faction's. False puts it back on the faction colour and leaves the three channels alone. |
| `valid` | `bool` | read-only | True while the object this reference names is still alive. Every other member of a dead reference reads null; reading one is never an error. |

## Methods

### attackArmy

```
Army.attackArmy(defender: Army) -> int
```

Attack another stack. Refused when the defender is inside a settlement or fort - that is an assault. Issue-and-return. Campaign only.

| Parameter | Type | Description |
| --- | --- | --- |
| `defender` | `Army` |  |

**Returns** `int` — 0 failed, 1 issued.

### attackWith

```
Army.attackWith(units: array, x: int, y: int) -> bool
```

Attack a tile with a SUBSET of this stack, as dragging those unit cards onto an enemy does. Every unit must be in this army. Whole-stack, or adjacent with a named general, and the stack attacks as it stands; otherwise the units are split out under a floating general first. Campaign only.

| Parameter | Type | Description |
| --- | --- | --- |
| `units` | `array` | an array of Unit references. |
| `x` | `int` |  |
| `y` | `int` |  |

**Returns** `bool` — False when the tile holds nothing to attack.

### besiegeFort

```
Army.besiegeFort(fort: Fort, assault: bool) -> bool
```

Besiege or assault a fort. Campaign only.

| Parameter | Type | Description |
| --- | --- | --- |
| `fort` | `Fort` |  |
| `assault` | `bool` |  |

**Returns** `bool`

### besiegeSettlement

```
Army.besiegeSettlement(settlement: Settlement, assault: bool) -> bool
```

Besiege or assault a settlement. Issue-and-return: the order is queued on the general and resolves over the following ticks. Campaign only.

| Parameter | Type | Description |
| --- | --- | --- |
| `settlement` | `Settlement` |  |
| `assault` | `bool` |  |

**Returns** `bool`

### blockadePort

```
Army.blockadePort(port: Port) -> bool
```

Blockade a port. Issue-and-return: the fleet paths to it. Writing `blockedPort` is the immediate state change. Campaign only.

| Parameter | Type | Description |
| --- | --- | --- |
| `port` | `Port` |  |

**Returns** `bool` — whether the order was issued.

### blockadePortAt

```
Army.blockadePortAt(x: int, y: int) -> bool
```

Blockade the port on a tile. Takes coordinates rather than a port, because there is no port reference type yet. Campaign only.

| Parameter | Type | Description |
| --- | --- | --- |
| `x` | `int` |  |
| `y` | `int` |  |

**Returns** `bool` — false when there is no port there.

### buildWatchtower

```
Army.buildWatchtower() -> bool
```

Build a watchtower on the stack's tile. The engine's checks run: a named general, not sieging, a valid tile, enough money. Campaign only.

**Returns** `bool`

### canAssault

```
Army.canAssault(target: Settlement) -> bool
```

Whether this stack could assault a settlement. False while attackPrevented is set. Campaign only.

| Parameter | Type | Description |
| --- | --- | --- |
| `target` | `Settlement` |  |

**Returns** `bool`

### canAssaultFort

```
Army.canAssaultFort(target: Fort) -> bool
```

Whether this stack could assault a fort. False while attackPrevented is set. Campaign only.

| Parameter | Type | Description |
| --- | --- | --- |
| `target` | `Fort` |  |

**Returns** `bool`

### canBesiege

```
Army.canBesiege(target: Settlement) -> bool
```

Whether this stack could besiege a settlement. False while attackPrevented is set. Campaign only.

| Parameter | Type | Description |
| --- | --- | --- |
| `target` | `Settlement` |  |

**Returns** `bool`

### canBesiegeFort

```
Army.canBesiegeFort(target: Fort) -> bool
```

Whether this stack could besiege a fort. False while attackPrevented is set. Campaign only.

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

Create a unit in this stack by its export_descr_unit name. Refused while the stack is in a battle.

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

Create a unit in this stack from a UnitType. Refused while the stack is in a battle.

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

A dead-or-fled unit by index. Battle only.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` |  |

**Returns** `Unit?`

### defineUnitGroup

```
Army.defineUnitGroup(name: string, seedUnit: Unit) -> UnitGroup?
```

Put a unit into the stack's first free unit-group slot. The name goes into the battle script's own label table, so the DSL and the `unit_group_*` script commands resolve the group by it afterwards. Battle only.

| Parameter | Type | Description |
| --- | --- | --- |
| `name` | `string` |  |
| `seedUnit` | `Unit` |  |

**Returns** `UnitGroup?` — null when every slot is in use.

### fieldConstructionTest

```
Army.fieldConstructionTest(what: int) -> int
```

Whether this stack could raise a field construction on its own tile, and when it could not, which of the engine's reasons stopped it - what the native prints in the dead button's tooltip. Rome never answers `disabled`. Campaign only.

| Parameter | Type | Description |
| --- | --- | --- |
| `what` | `int` | 0 fort, 1 watchtower, 2 deconstruct a watchtower. |

**Returns** `int` — An Enum.FieldConstruction value; `ok` is 0.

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

### infoText

```
Army.infoText() -> table
```

The two lines the native support-army box writes about this army: { morale, fatigue }, each averaged over its units, rounded and translated the way the engine does it. Script does not repeat the arithmetic or the mapping.

**Returns** `table` — { morale, fatigue } - strings, empty for an army with no units.

### infoVisibleTo

```
Army.infoVisibleTo(faction: Faction, category: int) -> bool
```

Whether `faction` may see a category of this army's info under the spying rules (owner sees all). `category` is an Enum.SpyInfo value (e.g. numbers=2, armyLoyalty=7).

| Parameter | Type | Description |
| --- | --- | --- |
| `faction` | `Faction` |  |
| `category` | `int` |  |

**Returns** `bool`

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

End the blockade this fleet is maintaining. Campaign only.

**Returns** `bool` — false when it was not blockading.

### liftSiege

```
Army.liftSiege() -> bool
```

End the siege this stack is conducting. Campaign only.

**Returns** `bool` — false when it was not besieging.

### mergeInto

```
Army.mergeInto(target: Army, force: bool) -> Army?
```

Merge this stack into another; the target absorbs it. Campaign only.

| Parameter | Type | Description |
| --- | --- | --- |
| `target` | `Army` |  |
| `force` | `bool` | false runs the engine's can-receive check first. |

**Returns** `Army?` — the surviving stack.

### mergeUnits

```
Army.mergeUnits() -> bool
```

Fold every pair of same-type units in this stack together, as the automerge shortcut does. Units carrying a named general are left alone, and the card rack is rebuilt afterwards. Campaign only.

**Returns** `bool` — False when the stack holds fewer than two units.

### moveTo

```
Army.moveTo(x: int, y: int, forceMerge: bool) -> Army?
```

Order the whole stack to a tile - the order the game gives when you select all its units and right-click the map. ISSUE-AND-RETURN: it walks over the following frames and spends movement points, and a route longer than one turn carries on in later turns. As in the game, a land stack's agents leave it first and step off onto a neighbouring tile; they do not go along. An own stack, settlement or fort on the tile is merged into on arrival. The units walk as a NEW stack - this reference then stops being valid, use the returned one - when a named character leads them (he goes with them) or when forceMerge is true. Campaign only.

| Parameter | Type | Description |
| --- | --- | --- |
| `x` | `int` |  |
| `y` | `int` |  |
| `forceMerge` | `bool` | false lets a captain's stack walk as itself, and when an adjacent merge will not fit the player's faction gets the exchange screen instead of the move. true always walks as a new stack and never opens the screen. |

**Returns** `Army?` — the stack the units are in once the order is issued - the new one when they were moved into one.

### moveUnit

```
Army.moveUnit(units: Unit|array, index: int) -> bool
```

Move a unit, or a whole block of them, to a slot in the stack - the insert the native card drag performs, not a swap. A block keeps its own relative order and comes out contiguous. Named generals never move and never give up a slot, so the block lands around them. The whole permutation is planned before any of it is issued, which a loop of single moves cannot do: the engine queues these and the stack does not actually reorder until the queue drains. Campaign only.

| Parameter | Type | Description |
| --- | --- | --- |
| `units` | `Unit|array` | one unit of this stack, or an array of them. |
| `index` | `int` | 0 .. unitCount; unitCount puts the block last. |

**Returns** `bool` — False when none of the units could move.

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

### supportOrderMove

```
Army.supportOrderMove(x: float, y: float, z: float) -> bool
```

Send a support army to a point on the battlefield - the pane's fourth order, which is a position rather than a stance, so it is not an Enum.SupportOrder value. Medieval II only. Battle only.

| Parameter | Type | Description |
| --- | --- | --- |
| `x` | `float` | World x. |
| `y` | `float` | World y (height). |
| `z` | `float` | World z. |

**Returns** `bool` — False in Rome, or when this army is not a support army.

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

