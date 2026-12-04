# game.options

*Squirrel (house API) · namespace*

The preferences a script has any business touching. Deliberately short - the graphics and hotseat settings no campaign script has a reason to write are not here.

[← index](../README.md)

## Functions

### autosave

```
game.options.autosave() -> bool
```

Is end-of-turn autosave on.

**Returns** `bool` — True when on.

### battleDifficulty

```
game.options.battleDifficulty() -> int
```

Battle difficulty level.

**Returns** `int` — The level.

### campaignDifficulty

```
game.options.campaignDifficulty() -> int
```

Campaign difficulty level.

**Returns** `int` — The level.

### campaignSpeed

```
game.options.campaignSpeed() -> int
```

Campaign-map game speed multiplier.

**Returns** `int` — The multiplier.

### disableEvents

```
game.options.disableEvents() -> bool
```

Are historic events suppressed.

**Returns** `bool` — True when suppressed.

### fogOfWar

```
game.options.fogOfWar() -> bool
```

Is fog of war on.

**Returns** `bool` — True when on.

### maxSoldiersOnBattlefield

```
game.options.maxSoldiersOnBattlefield() -> int
```

Soldier cap for a battle.

**Returns** `int` — The cap.

### setAutosave

```
game.options.setAutosave(enabled: bool) -> bool
```

Turn end-of-turn autosave on or off.

| Parameter | Type | Description |
| --- | --- | --- |
| `enabled` | `bool` | New state. |

**Returns** `bool` — True when the write happened.

### setBattleDifficulty

```
game.options.setBattleDifficulty(level: int) -> bool
```

Set the battle difficulty level.

| Parameter | Type | Description |
| --- | --- | --- |
| `level` | `int` | The level. |

**Returns** `bool` — True when the write happened.

### setCampaignDifficulty

```
game.options.setCampaignDifficulty(level: int) -> bool
```

Set the campaign difficulty level.

| Parameter | Type | Description |
| --- | --- | --- |
| `level` | `int` | The level. |

**Returns** `bool` — True when the write happened.

### setCampaignSpeed

```
game.options.setCampaignSpeed(speed: int) -> bool
```

Set the campaign-map game speed multiplier. 0 or less is refused: it hangs the campaign map, and the engine's next preference pass would rewrite it anyway.

| Parameter | Type | Description |
| --- | --- | --- |
| `speed` | `int` | Multiplier, greater than 0. |

**Returns** `bool` — True when the write happened.

### setDisableEvents

```
game.options.setDisableEvents(disabled: bool) -> bool
```

Suppress or allow historic events.

| Parameter | Type | Description |
| --- | --- | --- |
| `disabled` | `bool` | New state. |

**Returns** `bool` — True when the write happened.

### setFogOfWar

```
game.options.setFogOfWar(enabled: bool) -> bool
```

Turn fog of war on or off.

| Parameter | Type | Description |
| --- | --- | --- |
| `enabled` | `bool` | New state. |

**Returns** `bool` — True when the write happened.

### setMaxSoldiersOnBattlefield

```
game.options.setMaxSoldiersOnBattlefield(cap: int) -> bool
```

Set the soldier cap for a battle.

| Parameter | Type | Description |
| --- | --- | --- |
| `cap` | `int` | New cap. |

**Returns** `bool` — True when the write happened.

### setSkipAiFactions

```
game.options.setSkipAiFactions(mode: int) -> bool
```

Set whether the camera follows AI factions.

| Parameter | Type | Description |
| --- | --- | --- |
| `mode` | `int` | 0 follow, 1 skip. |

**Returns** `bool` — True when the write happened.

### setUnitSize

```
game.options.setUnitSize(bucket: int) -> bool
```

Set the unit size bucket.

| Parameter | Type | Description |
| --- | --- | --- |
| `bucket` | `int` | Bucket ordinal. |

**Returns** `bool` — True when the write happened.

### skipAiFactions

```
game.options.skipAiFactions() -> int
```

Does the camera follow AI factions on their turn: 0 follow, 1 skip.

**Returns** `int` — The mode.

### unitSize

```
game.options.unitSize() -> int
```

Unit size bucket: small, normal, large, huge.

**Returns** `int` — The bucket ordinal.

