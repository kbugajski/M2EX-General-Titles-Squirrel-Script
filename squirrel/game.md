# game

*Squirrel (house API) · namespace*

The running game: where it is installed, what its databases say, what is on the map, and the campaign-script bridge.

[← index](../README.md)

## Functions

### climateCount

```
game.climateCount() -> int
```

How many climates the map declares.

**Returns** `int` — Climate count.

### climateId

```
game.climateId(name: string) -> int
```

A climate's index by name.

| Parameter | Type | Description |
| --- | --- | --- |
| `name` | `string` | Climate name. |

**Returns** `int` — The index, or -1.

### climateName

```
game.climateName(index: int) -> string
```

A climate's internal name.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` | Climate index. |

**Returns** `string` — The name, or empty.

### copyFile

```
game.copyFile(from: string, to: string) -> bool
```

Copy a file or directory tree on the real filesystem, overwriting. OS paths, not VFS paths - this is for staging generated data next to the mod, and it is not sandboxed.

| Parameter | Type | Description |
| --- | --- | --- |
| `from` | `string` | Source path. |
| `to` | `string` | Destination path. |

**Returns** `bool` — True when the copy happened.

### cultureCount

```
game.cultureCount() -> int
```

How many cultures the data files declare.

**Returns** `int` — Culture count.

### cultureId

```
game.cultureId(name: string) -> int
```

A culture's index by name.

| Parameter | Type | Description |
| --- | --- | --- |
| `name` | `string` | Culture name. |

**Returns** `int` — The index, or -1.

### cultureName

```
game.cultureName(index: int) -> string
```

A culture's internal name, as spelled in descr_cultures.txt.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` | Culture index. |

**Returns** `string` — The name, or an empty string.

### evaluateCondition

```
game.evaluateCondition(condition: string) -> bool
```

Evaluate one campaign-script condition line against the event trigger currently in scope, or against a null trigger when there is none.

| Parameter | Type | Description |
| --- | --- | --- |
| `condition` | `string` | e.g. "I_TurnNumber > 5". |

**Returns** `bool` — The condition's value; false when it does not parse.

### eventCounter

```
game.eventCounter(name: string) -> int?
```

An event counter - the family `set_event_counter` writes and `I_EventCounter` tests. Null when there is no such counter, which is a different answer from 0.

| Parameter | Type | Description |
| --- | --- | --- |
| `name` | `string` | Counter name. |

**Returns** `int?` — The value, or null.

### faction

```
game.faction(index: int) -> Faction?
```

A faction by its index in the campaign's faction list.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` | 0-based index. |

**Returns** `Faction?` — The faction, or null.

### factionCount

```
game.factionCount() -> int
```

How many factions are in the running campaign.

**Returns** `int` — Faction count.

### factionRecord

```
game.factionRecord(factionId: int) -> FactionRecord?
```

The parsed descr_sm_factions record for a faction id: colours, banners, horde settings, custom-battle availability. Exists whether or not that faction is in the running campaign, which is what separates it from Faction. Nothing on it is saved - it is rebuilt from the data files on every load, so re-apply changes after loading.

| Parameter | Type | Description |
| --- | --- | --- |
| `factionId` | `int` | Faction id. |

**Returns** `FactionRecord?` — The record, or null.

### factionRecordCount

```
game.factionRecordCount() -> int
```

How many faction records the data files declare. Not the number of factions in the campaign.

**Returns** `int` — Record count.

### groundMoveCost

```
game.groundMoveCost(groundType: int) -> float?
```

A strategic ground type's movement cost multiplier.

| Parameter | Type | Description |
| --- | --- | --- |
| `groundType` | `int` | Ground-type index. |

**Returns** `float?` — The cost, or null.

### isTileFree

```
game.isTileFree(x: int, y: int) -> bool
```

Is a tile on the map, passable and unoccupied - the three things that make a spawn coordinate usable.

| Parameter | Type | Description |
| --- | --- | --- |
| `x` | `int` | Tile x. |
| `y` | `int` | Tile y. |

**Returns** `bool` — True when the tile is usable.

### isTileVisible

```
game.isTileVisible(faction: Faction, x: int, y: int) -> bool?
```

Is a tile currently visible to a faction. Having been seen once does not count.

| Parameter | Type | Description |
| --- | --- | --- |
| `faction` | `Faction` | The faction. |
| `x` | `int` | Tile x. |
| `y` | `int` | Tile y. |

**Returns** `bool?` — Visibility, or null for a dead faction or an off-map tile.

### load

```
game.load(path: string) -> bool
```

Load a campaign save. Queued: the swap happens at the top of the next frame, so the calling script runs to its end first.

| Parameter | Type | Description |
| --- | --- | --- |
| `path` | `string` | Save name or path. |

**Returns** `bool` — True when the load was queued.

### localFactionId

```
game.localFactionId() -> int
```

The faction the human is playing in the running campaign. Not the front-end selection - that one only means anything before the campaign starts.

**Returns** `int` — Faction id, or -1.

### log

```
game.log(message: string)
```

Write a line to the engine log under the script channel.

| Parameter | Type | Description |
| --- | --- | --- |
| `message` | `string` | The line. |

### modName

```
game.modName() -> string
```

The last component of modPath().

**Returns** `string` — e.g. "bare_geomod".

### modPath

```
game.modPath() -> string
```

The active mod's directory, relative to the game root.

**Returns** `string` — e.g. "mods/bare_geomod"; empty with no mod.

### playSound

```
game.playSound(soundEvent: int) -> bool
```

Play a sound event by its enum value.

| Parameter | Type | Description |
| --- | --- | --- |
| `soundEvent` | `int` | Sound event enum value. |

**Returns** `bool` — True when the event was dispatched.

### pluginPath

```
game.pluginPath() -> string
```

The directory the Lua entry script was loaded from. Of interest to a Squirrel mod only when it has to find files a Lua mod put there.

**Returns** `string` — Path with a trailing separator, or empty.

### regionOwner

```
game.regionOwner(regionId: int) -> Faction?
```

The faction that owns a region. The true owner, not the fog-of-war-filtered one.

| Parameter | Type | Description |
| --- | --- | --- |
| `regionId` | `int` | Region id. |

**Returns** `Faction?` — The owner, or null.

### religionCount

```
game.religionCount() -> int
```

How many religions the data files declare. 0 on Rome.

**Returns** `int` — Religion count.

### religionId

```
game.religionId(name: string) -> int
```

A religion's index by name. Medieval only.

| Parameter | Type | Description |
| --- | --- | --- |
| `name` | `string` | Religion name. |

**Returns** `int` — The index, or -1.

### religionName

```
game.religionName(index: int) -> string
```

A religion's internal name. Medieval only; Rome has no religion database and answers with an empty string.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` | Religion index. |

**Returns** `string` — The name, or an empty string.

### reloadScripts

```
game.reloadScripts() -> bool
```

Restart the script world with validation: a candidate pair of VMs is built and `persistent` carried across, and the swap only happens on a clean load. Calling this from a script destroys the closure that called it, so it is the last thing that script does.

**Returns** `bool` — True when the new script world is live.

### runConsoleCommand

```
game.runConsoleCommand(command: string, args: string) -> string
```

Run one dev-console verb. Returns the console's message, EMPTY when it had nothing to say.

| Parameter | Type | Description |
| --- | --- | --- |
| `command` | `string` | Verb name. |
| `args` | `string` | The rest of the line; pass "" for none. |

**Returns** `string` — The console's message, or an empty string.

### runScriptCommand

```
game.runScriptCommand(command: string, args: string) -> bool
```

Run one campaign-script command through the engine's own parser and token table. A scope-opening command (if / while / monitor_event) always fails: its terminator is not on the line.

| Parameter | Type | Description |
| --- | --- | --- |
| `command` | `string` | The bare token, e.g. "set_event_counter". |
| `args` | `string` | The rest of the line; pass "" for none. |

**Returns** `bool` — True when the command parsed and ran.

### save

```
game.save(path: string) -> bool
```

Write a campaign save, synchronously. A bare name lands in the mod's saves folder; a path with a separator is used verbatim, relative to the game root.

| Parameter | Type | Description |
| --- | --- | --- |
| `path` | `string` | Save name or path. |

**Returns** `bool` — True when the file is on disk.

### setAncillaryLimit

```
game.setAncillaryLimit(limit: int) -> bool
```

How many ancillaries one character may hold; the default is 8. The 127 ceiling is the save format's. Medieval only.

| Parameter | Type | Description |
| --- | --- | --- |
| `limit` | `int` | 0 to 127. |

**Returns** `bool` — True when the write happened.

### setArmourUpgradePoints

```
game.setArmourUpgradePoints(points: int) -> bool
```

Combat points granted per armour-upgrade level; vanilla is 2 in both ports.

| Parameter | Type | Description |
| --- | --- | --- |
| `points` | `int` | Points per level. |

**Returns** `bool` — True when the write happened.

### setEventCounter

```
game.setEventCounter(name: string, value: int) -> bool
```

Set an event counter, creating it when absent. Goes through the engine's own command, so a monitor watching the counter fires.

| Parameter | Type | Description |
| --- | --- | --- |
| `name` | `string` | Counter name. |
| `value` | `int` | New value. |

**Returns** `bool` — True when the write happened.

### setGroundMoveCost

```
game.setGroundMoveCost(groundType: int, cost: float) -> bool
```

Set a ground type's movement cost. The pathfinder's precomputed per-tile entry costs are invalidated with it, so the change is visible on the next move.

| Parameter | Type | Description |
| --- | --- | --- |
| `groundType` | `int` | Ground-type index. |
| `cost` | `float` | New cost. |

**Returns** `bool` — True when the write happened.

### setIgnoreRecruitmentOwnership

```
game.setIgnoreRecruitmentOwnership(ignore: bool) -> bool
```

Skip the EDU ownership test in the recruitment filter, so a settlement may recruit a unit whose ownership line does not name its faction. For mods that build their roster at runtime.

Scope: the recruitment filter and the EDB recruit-line cross-check only. Custom battles, the editors, bribery, mercenaries, bodyguards, rebel spawns and the AI's production shortlist all still honour ownership. Not saved.

| Parameter | Type | Description |
| --- | --- | --- |
| `ignore` | `bool` | True to skip the test. |

**Returns** `bool` — True when the write happened.

### setStratText

```
game.setStratText(key: string, value: string) -> bool
```

Replace an existing strat-screen string. That table's key space is frozen at compile time, so a new key cannot be added.

| Parameter | Type | Description |
| --- | --- | --- |
| `key` | `string` | The key. |
| `value` | `string` | The new text. |

**Returns** `bool` — True when the key existed and was rewritten.

### setText

```
game.setText(key: string, value: string) -> bool
```

Replace an EXISTING key's text, in memory, for the rest of the session. Not saved: re-apply on load. An unknown key is refused rather than inserted.

| Parameter | Type | Description |
| --- | --- | --- |
| `key` | `string` | The key. |
| `value` | `string` | The new text. |

**Returns** `bool` — True when the key existed and was rewritten.

### setWatchtowerRange

```
game.setWatchtowerRange(tiles: int) -> bool
```

Watchtower sight range in tiles; the vanilla value is 10. Every existing watchtower's fog of war is recomputed on the spot, so the change shows immediately. Range 0 to 64. Not saved - re-apply on load.

| Parameter | Type | Description |
| --- | --- | --- |
| `tiles` | `int` | Sight range, 0 to 64. |

**Returns** `bool` — True when the write happened.

### setWeaponUpgradePoints

```
game.setWeaponUpgradePoints(points: int) -> bool
```

Combat points granted per weapon-upgrade level; the vanilla value is 3 on Medieval and 2 on Rome. Combat, the unit card, the tooltips and the AI's strength evaluation all read the same number, so they move together.

| Parameter | Type | Description |
| --- | --- | --- |
| `points` | `int` | Points per level. |

**Returns** `bool` — True when the write happened.

### showHistoricEvent

```
game.showHistoricEvent(picture: string, title: string, body: string) -> bool
```

Show a historic-event message to the player. The title and body are given directly; nothing is looked up in historic_events.txt.

| Parameter | Type | Description |
| --- | --- | --- |
| `picture` | `string` | Event picture name. |
| `title` | `string` | Message title. |
| `body` | `string` | Message body. |

**Returns** `bool` — True when the message was raised.

### stratText

```
game.stratText(key: string) -> string
```

Look a key up in the strat-screen string table.

| Parameter | Type | Description |
| --- | --- | --- |
| `key` | `string` | The key. |

**Returns** `string` — The text, or an empty string.

### text

```
game.text(key: string) -> string
```

Look a key up in the expanded string table (expanded.txt on Medieval, expanded_bi.txt on Rome).

| Parameter | Type | Description |
| --- | --- | --- |
| `key` | `string` | The key. |

**Returns** `string` — The text, or an empty string.

### tileMoveCost

```
game.tileMoveCost(fromX: int, fromY: int, toX: int, toY: int) -> float?
```

The movement cost of stepping between two ADJACENT tiles. One edge of the pathfinder's graph, not a path solve.

| Parameter | Type | Description |
| --- | --- | --- |
| `fromX` | `int` | From x. |
| `fromY` | `int` | From y. |
| `toX` | `int` | To x, adjacent. |
| `toY` | `int` | To y, adjacent. |

**Returns** `float?` — The cost, or null when either tile is off-map.

### tileRegionId

```
game.tileRegionId(x: int, y: int) -> int?
```

The region a tile belongs to.

| Parameter | Type | Description |
| --- | --- | --- |
| `x` | `int` | Tile x. |
| `y` | `int` | Tile y. |

**Returns** `int?` — Region id, or null for an off-map tile.

### toggleConsole

```
game.toggleConsole() -> bool
```

Show or hide the in-game console.

**Returns** `bool` — Always true.

