# FamilyLeaf

*Squirrel (house API) · type*

One person as the family scroll draws them: their record, which generation they are in, and who sits next to and under them. Held as the character they show rather than as a pointer, so a leaf you kept keeps meaning that person and reads null once the scroll stops drawing them.

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `childCount` | `int` | read-only | How many children are DRAWN under this leaf, which is not always how many the character has: the scroll drops a daughter whose husband is already in the tree, and drops the descendants of anyone now in another faction. |
| `generation` | `int` | read-only | The slot's reuse counter; 0 for the id-addressed types. Together with index it is the reference's whole identity, and it is what makes a stale reference detectable after the slot is handed to a different object. |
| `index` | `int` | read-only | The object's slot in its verification table. For the id-addressed types (Faction, Region) this is the id itself. |
| `parent` | `FamilyLeaf?` | read-only | The leaf this one hangs under. Null for the root, and null for a spouse - the scroll draws a wife beside her husband rather than under her own parents. |
| `record` | `CharacterRecord?` | read-only | The character this leaf is drawn for. |
| `spouse` | `FamilyLeaf?` | read-only | The leaf drawn alongside this one, or null for anyone unmarried or still a child. |
| `valid` | `bool` | read-only | True while the object this reference names is still alive. Every other member of a dead reference reads null; reading one is never an error. |

## Methods

### child

```
FamilyLeaf.child(index: int) -> FamilyLeaf?
```

A child leaf by index.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` | 0 .. childCount - 1. |

**Returns** `FamilyLeaf?` — The child, or null when out of range.

### isValid

```
FamilyLeaf.isValid() -> bool
```

The `valid` property, for callers who prefer a call.

**Returns** `bool` — True while the object is still alive.

