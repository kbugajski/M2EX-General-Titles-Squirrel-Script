# TraitLevel

*Squirrel (house API) · type*

One level of one trait definition: its threshold, its localised strings and its attribute effects.

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `description` | `string` | read/write | The displayed description. |
| `effectCount` | `int` | read-only | How many attribute effects it carries. |
| `effectsDescription` | `string` | read/write | The displayed effects text. |
| `epithetDescription` | `string` | read/write | The epithet this level grants, if any. |
| `gainDescription` | `string` | read/write | The message shown when the level is gained. |
| `generation` | `int` | read-only | The slot's reuse counter; 0 for the id-addressed types. Together with index it is the reference's whole identity, and it is what makes a stale reference detectable after the slot is handed to a different object. |
| `index` | `int` | read-only | The object's slot in its verification table. For the id-addressed types (Faction, Region) this is the id itself. |
| `level` | `int` | read-only | The level number. |
| `loseDescription` | `string` | read/write | The message shown when the level is lost. |
| `name` | `string` | read/write | The level's displayed name. |
| `threshold` | `int` | read/write | How many trait points reach this level. The thresholds have to stay ascending - the engine scans them backwards - so a negative value is refused. |
| `valid` | `bool` | read-only | True while the object this reference names is still alive. Every other member of a dead reference reads null; reading one is never an error. |

## Methods

### getEffect

```
TraitLevel.getEffect(index: int) -> table?
```

One of this level's attribute effects, as a read-only table with `id` and `value`.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` | 0 .. effectCount-1. |

**Returns** `table?` — null when out of range.

### isValid

```
TraitLevel.isValid() -> bool
```

The `valid` property, for callers who prefer a call.

**Returns** `bool` — True while the object is still alive.

