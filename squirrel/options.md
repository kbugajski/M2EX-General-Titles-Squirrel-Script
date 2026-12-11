# options

*Squirrel (house API) · namespace*

Preferences that are not campaign state, so they answer in a battle and in the frontend as well as on the campaign map.

[← index](../README.md)

## Functions

### armyMaxSize

```
options.armyMaxSize() -> int
```

The most units a campaign stack may hold in this game: 20, or 40 in the 40/40 army mode. Read-only - it is game state, saved with the campaign and taken from the host in multiplayer. A card rack sizes its rows against this rather than hardcoding twenty.

**Returns** `int` — The unit limit.

### failHdFeature

```
options.failHdFeature(feature: int) -> bool
```

Stand a feature down for THIS RUN because its modules failed to load. The preference is untouched, so next launch tries again.

| Parameter | Type | Description |
| --- | --- | --- |
| `feature` | `int` | An Enum.HdFeature value. |

**Returns** `bool` — True when the flag was set.

### hdFeature

```
options.hdFeature(feature: int) -> bool
```

Whether an HD UI feature should draw right now: the global hdUi switch, the player's own preference for it, and whether its modules loaded, all three.

| Parameter | Type | Description |
| --- | --- | --- |
| `feature` | `int` | An Enum.HdFeature value. |

**Returns** `bool` — True when it should draw.

### hdUi

```
options.hdUi() -> bool
```

Is the HD UI on - the switch above every feature. It follows the army mode chosen in the frontend, or the loaded game's mode when that needs the HD UI; there is no setter. A feature also needs its own preference and its modules to have loaded; ask hdFeature for all three.

**Returns** `bool` — True when on.

### isNormalHud

```
options.isNormalHud() -> bool
```

Whether the player is on the FULL battle HUD rather than the cut-down one - the axis the native rack's column count keys off. Rome carries the same switch under its own preference name.

**Returns** `bool` — True on the full HUD.

### radarFactionColours

```
options.radarFactionColours() -> bool
```

Whether radar blips are coloured by FACTION rather than by alliance. The options panel caches this into its checkbox when it opens, so a write while that panel is up is overwritten when the player clicks OK.

**Returns** `bool` — True for faction colours.

### setHdFeature

```
options.setHdFeature(feature: int, enabled: bool) -> bool
```

Turn an HD UI feature's PREFERENCE on or off; it saves. This is the player's setting and nothing else writes it.

| Parameter | Type | Description |
| --- | --- | --- |
| `feature` | `int` | An Enum.HdFeature value. |
| `enabled` | `bool` | New state. |

**Returns** `bool` — True when the write happened.

### setNormalHud

```
options.setNormalHud(enabled: bool) -> bool
```

Switch between the full and the minimal battle HUD; it saves. Refused in Rome, which builds its HUD once and cannot rebuild it.

| Parameter | Type | Description |
| --- | --- | --- |
| `enabled` | `bool` | True for the full HUD. |

**Returns** `bool` — True when the write happened.

### setRadarFactionColours

```
options.setRadarFactionColours(enabled: bool) -> bool
```

Switch radar blips between faction and alliance colours; it saves.

| Parameter | Type | Description |
| --- | --- | --- |
| `enabled` | `bool` | True for faction colours. |

**Returns** `bool` — True when the write happened.

### showReload

```
options.showReload() -> bool
```

Whether the player wants the missile reload indicator on unit cards. A script-drawn card should honour it rather than always drawing the fill.

**Returns** `bool` — True when on.

### showReloadArtillery

```
options.showReloadArtillery() -> bool
```

The same setting for artillery, which is separate.

**Returns** `bool` — True when on.

