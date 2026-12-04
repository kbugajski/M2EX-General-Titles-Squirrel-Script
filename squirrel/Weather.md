# Weather

*Squirrel (house API) · type*

The live weather block: the fog range, the wind strength and the current precipitation.

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `fogMax` | `float` | read-only | Distance at which fog is total. Medieval II only. |
| `fogMin` | `float` | read-only | Distance at which fog starts. Medieval II only; 0 in Rome, whose weather block carries no authored fog range. |
| `generation` | `int` | read-only | The slot's reuse counter; 0 for the id-addressed types. Together with index it is the reference's whole identity, and it is what makes a stale reference detectable after the slot is handed to a different object. |
| `index` | `int` | read-only | The object's slot in its verification table. For the id-addressed types (Faction, Region) this is the id itself. |
| `rainLevel` | `int` | read-only | How heavy the precipitation is. |
| `rainType` | `int` | read-only | The current precipitation type. |
| `valid` | `bool` | read-only | True while the object this reference names is still alive. Every other member of a dead reference reads null; reading one is never an error. |
| `windStrength` | `float` | read-only | Current wind strength. |

## Methods

### isValid

```
Weather.isValid() -> bool
```

The `valid` property, for callers who prefer a call.

**Returns** `bool` — True while the object is still alive.

