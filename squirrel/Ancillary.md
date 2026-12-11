# Ancillary

*Squirrel (house API) · type*

One export_descr_ancillaries.txt record. This is the database entry, not a per-character copy: every holder shares it, so a write here changes it for all of them.

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `description` | `string` | read/write | The displayed description. |
| `displayName` | `string` | read/write | The displayed name. |
| `effectCount` | `int` | read-only | How many attribute effects it carries. Read-only: acquiring an ancillary ADDS every entry of this list to the holder and removing it SUBTRACTS the entries present at that moment, so changing the length between the two leaves every current holder permanently mis-scored. Edit export_descr_ancillaries. |
| `effectsDescription` | `string` | read/write | The displayed effects text. |
| `generation` | `int` | read-only | The slot's reuse counter; 0 for the id-addressed types. Together with index it is the reference's whole identity, and it is what makes a stale reference detectable after the slot is handed to a different object. |
| `imagePath` | `string` | read/write | The UI image path. |
| `index` | `int` | read-only | The record's position in the ancillary database. Read-only, and a genuine SAVE KEY: this exact int is what a save stores for every ancillary any character holds, and the load resolves it back by position. Rename with `name`. |
| `isTransferable` | `bool` | read/write | Whether it can be handed to another character. Medieval II only. |
| `isUnique` | `bool` | read/write | Whether only one of these may exist in the game at a time. |
| `name` | `string` | read/write | The internal name. Renaming it in place breaks every data file and trigger that names the old one; logged loudly. |
| `type` | `string` | read/write | The ancillary type ("ancillary", "holy_relic", "title", ...). Medieval II only. |
| `valid` | `bool` | read-only | True while the object this reference names is still alive. Every other member of a dead reference reads null; reading one is never an error. |

## Methods

### getEffect

```
Ancillary.getEffect(index: int) -> table?
```

One of the ancillary's attribute effects, as a read-only table with `id` and `value`. `id` is an attribute index.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` | 0 .. effectCount-1. |

**Returns** `table?` — null when out of range.

### isCultureExcluded

```
Ancillary.isCultureExcluded(cultureId: int) -> bool
```

Whether a culture is barred from receiving it.

| Parameter | Type | Description |
| --- | --- | --- |
| `cultureId` | `int` |  |

**Returns** `bool`

### isValid

```
Ancillary.isValid() -> bool
```

The `valid` property, for callers who prefer a call.

**Returns** `bool` — True while the object is still alive.

