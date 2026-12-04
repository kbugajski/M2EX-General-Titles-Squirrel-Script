# Plaza

*Squirrel (house API) · type*

A capture point - what the engine calls a battle location.

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `alliance` | `int` | read-only | Which side is holding it, or -1. |
| `control` | `float` | read-only | How full the capture bar is, 0 to 1. |
| `controlPerSecond` | `float` | read-only | How much of the capture bar fills per second - the reciprocal of the hold time. |
| `generation` | `int` | read-only | The slot's reuse counter; 0 for the id-addressed types. Together with index it is the reference's whole identity, and it is what makes a stale reference detectable after the slot is handed to a different object. |
| `holdMinutes` | `float` | read/write | How many minutes it must be held for. Writable on Medieval II. |
| `index` | `int` | read-only | The object's slot in its verification table. For the id-addressed types (Faction, Region) this is the id itself. |
| `isCaptured` | `bool` | read-only | Whether it has been captured outright. |
| `isContested` | `bool` | read-only | Whether somebody currently holds it. |
| `sizeX` | `float` | read-only | Its full width: the diameter for a circular location, twice the half-width for a rectangular one. |
| `sizeY` | `float` | read-only | Its full height. |
| `valid` | `bool` | read-only | True while the object this reference names is still alive. Every other member of a dead reference reads null; reading one is never an error. |
| `x` | `float` | read-only | Its centre. |
| `y` | `float` | read-only | Its centre. |

## Methods

### isValid

```
Plaza.isValid() -> bool
```

The `valid` property, for callers who prefer a call.

**Returns** `bool` — True while the object is still alive.

### soldierCount

```
Plaza.soldierCount(alliance: int) -> int
```

How many soldiers of one side are standing on it.

| Parameter | Type | Description |
| --- | --- | --- |
| `alliance` | `int` | 0 .. 7. |

**Returns** `int`

