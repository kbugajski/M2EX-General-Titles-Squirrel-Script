# units

*Squirrel (house API) · namespace*

The unit-type registry: look records up, and create new ones.

A created type is a real export_descr_unit record appended to the table, so the buildings database, descr_strat and the recruitment pools see it with no translation. Create types from the unitDbParsed hook - after the last record is read and before anything derived from the table has run.

[← index](../README.md)

## Functions

### at

```
units.at(index: int) -> UnitType?
```

Look a unit type up by record index.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` |  |

**Returns** `UnitType?`

### clone

```
units.clone(baseIndex: int, key: int) -> UnitType?
```

Clone an existing type under the name "<base>_<key>".

| Parameter | Type | Description |
| --- | --- | --- |
| `baseIndex` | `int` | Record index of the type to copy. |
| `key` | `int` | A number that identifies the new type to your script. |

**Returns** `UnitType?` — Null when the base does not exist or the key is taken.

### count

```
units.count() -> int
```

How many unit types the database holds.

**Returns** `int`

### createFromFile

```
units.createFromFile(path: string, key: int) -> UnitType?
```

Create a type from a text file holding ONE export_descr_unit record.

| Parameter | Type | Description |
| --- | --- | --- |
| `path` | `string` |  |
| `key` | `int` |  |

**Returns** `UnitType?`

### generalUnit

```
units.generalUnit(factionId: int, upgraded: bool) -> UnitType?
```

The first type a faction owns that is flagged as a bodyguard.

| Parameter | Type | Description |
| --- | --- | --- |
| `factionId` | `int` |  |
| `upgraded` | `bool` | True for the post-reform bodyguard. |

**Returns** `UnitType?`

### get

```
units.get(name: string) -> UnitType?
```

Look a unit type up by its export_descr_unit name.

| Parameter | Type | Description |
| --- | --- | --- |
| `name` | `string` |  |

**Returns** `UnitType?`

### indexOf

```
units.indexOf(name: string) -> int
```

The record index of a unit type by name; -1 when unknown.

| Parameter | Type | Description |
| --- | --- | --- |
| `name` | `string` |  |

**Returns** `int`

