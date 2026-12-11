# UI.time

*Squirrel (house API) · namespace*

The overlay's frame clock - the same one the key-repeat and double-click timers run on, so an animation stepped from delta() and a key repeating are moving by identical numbers.

[← index](../README.md)

## Functions

### delta

```
UI.time.delta() -> float
```

Seconds the last frame took.

**Returns** `float` — Frame time in seconds.

### fps

```
UI.time.fps() -> float
```

Frames per second, averaged over the last 120 frames.

**Returns** `float` — Averaged frames per second.

