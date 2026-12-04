# SiegeEngine

*Squirrel (house API) · type*

One siege engine. Addressed by the battle-unique id it already carries, so it survives the engine list being compacted.

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `angle` | `float` | read-only | Its facing in radians. |
| `crew` | `Unit?` | read-only | The unit crewing it, or null. |
| `fireLevel` | `float` | read-only | How far the fire has taken hold. |
| `generation` | `int` | read-only | The slot's reuse counter; 0 for the id-addressed types. Together with index it is the reference's whole identity, and it is what makes a stale reference detectable after the slot is handed to a different object. |
| `health` | `int` | read/write | Its remaining health. Writing zero does NOT run the death notification. |
| `id` | `int` | read-only | Its battle-unique id. |
| `index` | `int` | read-only | The object's slot in its verification table. For the id-addressed types (Faction, Region) this is the id itself. |
| `isBurning` | `bool` | read/write | Whether it is on fire. Writing true ignites it; writing false is refused, because ignition only goes one way. |
| `mass` | `float` | read-only | Its physical mass. |
| `previousCrew` | `Unit?` | read-only | The unit that crewed it before, or null. |
| `record` | `EngineRecord?` | read-only | The descr_engines row this engine was built from. Null only while one is still being built. |
| `type` | `int` | read-only | Its class from descr_engines - the fine-grained one, not the four-value type the crewing unit carries. |
| `valid` | `bool` | read-only | True while the object this reference names is still alive. Every other member of a dead reference reads null; reading one is never an error. |
| `x` | `float` | read-only | Its position. x and z are the ground plane, y is the height. |
| `y` | `float` | read-only | Its height. |
| `z` | `float` | read-only | Its position. |

## Methods

### isValid

```
SiegeEngine.isValid() -> bool
```

The `valid` property, for callers who prefer a call.

**Returns** `bool` — True while the object is still alive.

