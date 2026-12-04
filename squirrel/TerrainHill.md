# TerrainHill

*Squirrel (house API) · type*

A hill the AI considers worth defending.

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `defensibleLength` | `float` | read-only | Its defensible length. Not an enclosed area. |
| `firstLine` | `TerrainLine?` | read-only | The first segment of its ridge line. |
| `generation` | `int` | read-only | The slot's reuse counter; 0 for the id-addressed types. Together with index it is the reference's whole identity, and it is what makes a stale reference detectable after the slot is handed to a different object. |
| `index` | `int` | read-only | The object's slot in its verification table. For the id-addressed types (Faction, Region) this is the id itself. |
| `radius` | `float` | read-only | Its radius. |
| `valid` | `bool` | read-only | True while the object this reference names is still alive. Every other member of a dead reference reads null; reading one is never an error. |
| `x` | `float` | read-only | Its centre. |
| `y` | `float` | read-only | Its centre height. |
| `z` | `float` | read-only | Its centre. |

## Methods

### isValid

```
TerrainHill.isValid() -> bool
```

The `valid` property, for callers who prefer a call.

**Returns** `bool` — True while the object is still alive.

