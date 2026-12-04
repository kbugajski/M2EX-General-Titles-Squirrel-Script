# TraitType

*Squirrel (house API) · type*

One export_descr_character_traits.txt trait definition, shared by every character who has the trait.

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `antiTraitCount` | `int` | read-only | How many anti-traits it lists. |
| `generation` | `int` | read-only | The slot's reuse counter; 0 for the id-addressed types. Together with index it is the reference's whole identity, and it is what makes a stale reference detectable after the slot is handed to a different object. |
| `index` | `int` | read-only | The trait's position in the trait database. |
| `isHidden` | `bool` | read/write | Whether the trait is hidden from the player. |
| `levelCount` | `int` | read-only | ONE OVER the number of authored levels: index 0 of the level array is a synthetic level-0 entry the parser pushes before reading any Level line. `getLevel` adds the 1 for you. |
| `name` | `string` | read/write | The internal name. Renaming breaks every trigger that names the old one; logged loudly. |
| `noGoingBackLevel` | `int` | read/write | The level below which this trait can no longer fall once reached. |
| `valid` | `bool` | read-only | True while the object this reference names is still alive. Every other member of a dead reference reads null; reading one is never an error. |

## Methods

### getAntiTrait

```
TraitType.getAntiTrait(index: int) -> TraitType?
```

One anti-trait by index.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` |  |

**Returns** `TraitType?`

### getLevel

```
TraitType.getLevel(index: int) -> TraitLevel?
```

One authored level, 0-based - `getLevel(0)` is the first real one.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` | 0 .. levelCount-2. |

**Returns** `TraitLevel?`

### isAntiTraitLethal

```
TraitType.isAntiTraitLethal(index: int) -> bool
```

Whether the anti-trait at this index is a LethalAntiTraits entry: gaining any points of it removes the host trait entirely, rather than draining it point-for-point.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` |  |

**Returns** `bool`

### isCharacterTypeValid

```
TraitType.isCharacterTypeValid(characterType: int) -> bool
```

Whether a character type may hold this trait.

| Parameter | Type | Description |
| --- | --- | --- |
| `characterType` | `int` |  |

**Returns** `bool`

### isCultureExcluded

```
TraitType.isCultureExcluded(cultureId: int) -> bool
```

Whether a culture is barred from this trait.

| Parameter | Type | Description |
| --- | --- | --- |
| `cultureId` | `int` |  |

**Returns** `bool`

### isValid

```
TraitType.isValid() -> bool
```

The `valid` property, for callers who prefer a call.

**Returns** `bool` — True while the object is still alive.

