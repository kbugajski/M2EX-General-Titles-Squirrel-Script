# game.camera

*Squirrel (house API) · namespace*

The campaign-map camera.

[← index](../README.md)

## Functions

### jumpTo

```
game.camera.jumpTo(x: int, y: int) -> bool
```

Put the camera on a tile immediately.

| Parameter | Type | Description |
| --- | --- | --- |
| `x` | `int` | Tile x. |
| `y` | `int` | Tile y. |

**Returns** `bool` — True when the camera moved.

### moveTo

```
game.camera.moveTo(x: int, y: int) -> bool
```

Glide the camera to a tile. Issues the move; the camera arrives over the next few frames.

| Parameter | Type | Description |
| --- | --- | --- |
| `x` | `int` | Tile x. |
| `y` | `int` | Tile y. |

**Returns** `bool` — True when the move was issued.

### setZoom

```
game.camera.setZoom(zoom: float) -> bool
```

Set the camera zoom. 0 is right up close, 1 is far out; the engine clamps.

| Parameter | Type | Description |
| --- | --- | --- |
| `zoom` | `float` | 0 to 1. |

**Returns** `bool` — True when the zoom was applied.

