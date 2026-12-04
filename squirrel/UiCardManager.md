# UiCardManager

*Squirrel (house API) · type*

What the player currently has selected, and the unit cards along the bottom of the screen. One per game; reach it with `ui.cardManager()`.

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `generation` | `int` | read-only | The slot's reuse counter; 0 for the id-addressed types. Together with index it is the reference's whole identity, and it is what makes a stale reference detectable after the slot is handed to a different object. |
| `index` | `int` | read-only | The object's slot in its verification table. For the id-addressed types (Faction, Region) this is the id itself. |
| `selectedCharacter` | `Character?` | read/write | The character the player has selected, or null. Writing it selects that character, without the click's voice-over. |
| `selectedEnemyCharacter` | `Character?` | read-only | The selected character, but only while it belongs to somebody other than the player. |
| `selectedEnemyFort` | `Fort?` | read-only | The selected fort, but only while it belongs to somebody other than the player. |
| `selectedEnemySettlement` | `Settlement?` | read-only | The selected settlement, but only while it belongs to somebody other than the player. Null otherwise, including when the player's own is selected. |
| `selectedFort` | `Fort?` | read/write | The fort the player has selected, or null. Writing it selects that fort. |
| `selectedSettlement` | `Settlement?` | read/write | The settlement the player has selected, or null. Writing it SELECTS that settlement: the cards, the scroll and the highlight all follow. |
| `selectedUnitCount` | `int` | read-only | How many unit cards are selected right now. |
| `unitCardCount` | `int` | read-only | How many unit cards exist right now - the whole displayed army, not just the selected part. |
| `valid` | `bool` | read-only | True while the object this reference names is still alive. Every other member of a dead reference reads null; reading one is never an error. |

## Methods

### isValid

```
UiCardManager.isValid() -> bool
```

The `valid` property, for callers who prefer a call.

**Returns** `bool` — True while the object is still alive.

### selectedUnit

```
UiCardManager.selectedUnit(index: int) -> Unit?
```

The unit behind the n-th SELECTED unit card. A card has no identity worth handing out, so this returns the unit.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` | 0 .. selectedUnitCount - 1. |

**Returns** `Unit?` — The unit, or null.

### unitAt

```
UiCardManager.unitAt(index: int) -> Unit?
```

The unit behind the n-th unit card, selected or not. Works in battle and on the campaign map.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` | 0 .. unitCardCount - 1. |

**Returns** `Unit?` — The unit, or null.

