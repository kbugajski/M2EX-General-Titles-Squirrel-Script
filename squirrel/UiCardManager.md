# UiCardManager

*Squirrel (house API) · type*

What the player currently has selected, and the unit cards along the bottom of the screen. One per game; reach it with `ui.cardManager()`.

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `cardDragging` | `bool` | read-only | Whether a unit card is being dragged right now. An overlay drawn on the cards wants to hide itself while one is moving. |
| `generation` | `int` | read-only | The slot's reuse counter; 0 for the id-addressed types. Together with index it is the reference's whole identity, and it is what makes a stale reference detectable after the slot is handed to a different object. |
| `hoveredArmy` | `Army?` | read-only | The army the cursor is over, taken from the character it is over - there is no army hover slot of its own, so this is null over a stack the cursor is not on a character of (placeholder). Campaign only. |
| `hoveredCharacter` | `Character?` | read-only | The character the cursor is over, whoever owns it. Null over nothing, over ground the player has not seen, and while a character action is playing out. Campaign only. |
| `hoveredFort` | `Fort?` | read-only | The fort the cursor is over, whoever owns it. Null while the cursor is over a settlement - the two share one hover slot. Campaign only. |
| `hoveredSettlement` | `Settlement?` | read-only | The settlement the cursor is over, whoever owns it. A settlement and a fort share one hover slot, so this is null while the cursor is over a fort. Campaign only. |
| `index` | `int` | read-only | The object's slot in its verification table. For the id-addressed types (Faction, Region) this is the id itself. |
| `selectedArmy` | `Army?` | read-only | The army the player currently has selected, taken from the selected character's stack, while it belongs to the player. Null otherwise (placeholder). Campaign only. |
| `selectedCharacter` | `Character?` | read/write | The character the player has selected, or null. Writing it selects that character, without the click's voice-over. Campaign only. |
| `selectedEnemyArmy` | `Army?` | read-only | The selected army, but only while it belongs to somebody other than the player (placeholder). Campaign only. |
| `selectedEnemyCharacter` | `Character?` | read-only | The selected character, but only while it belongs to somebody other than the player. Campaign only. |
| `selectedEnemyFort` | `Fort?` | read-only | The selected fort, but only while it belongs to somebody other than the player. Campaign only. |
| `selectedEnemySettlement` | `Settlement?` | read-only | The selected settlement, but only while it belongs to somebody other than the player. Null otherwise, including when the player's own is selected. Campaign only. |
| `selectedFort` | `Fort?` | read/write | The fort the player has selected, or null. Writing it selects that fort. Campaign only. |
| `selectedGroupCount` | `int` | read-only | How many control groups are in the current selection. The formation buttons and the AI-link button key off selected GROUPS rather than selected units. |
| `selectedSettlement` | `Settlement?` | read/write | The settlement the player has selected, or null. Writing it SELECTS that settlement: the cards, the scroll and the highlight all follow. Campaign only. |
| `selectedUnitCount` | `int` | read/write | How many unit cards are selected right now. Writing it SHRINKS the selection - it deselects from the end of the list until the count matches, the way clicking a selected card off does. A count above the current one is refused: a number does not say which units to select, so use the `selected*` properties for that. |
| `supportArmyCardCount` | `int` | read-only | How many allied AI support armies have a card on the rack. Medieval II only - Rome never wired the support-army concept, so it answers 0 there. |
| `unitCardCount` | `int` | read-only | How many unit cards exist right now - the whole displayed army, not just the selected part. Read-only: a card is bound to a unit, so there is nothing to synthesise to grow the pool, and freeing one while its army is displayed would just drop a unit the player still owns off the bar. |
| `valid` | `bool` | read-only | True while the object this reference names is still alive. Every other member of a dead reference reads null; reading one is never an error. |

## Methods

### cardGroupId

```
UiCardManager.cardGroupId(index: int) -> int
```

The control group the card's unit belongs to, 0-based as the engine stores it and drawn as id + 1, or -1 when it is loose. The model group carries no id, so selectedGroup cannot tell you which tab a group is. Takes a CARD POOL index, not a rack position - unit.groupId answers for a unit you already hold.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` | Card index, same space as unitAt. |

**Returns** `int` — 0-based group, or -1.

### clearHighlight

```
UiCardManager.clearHighlight() -> bool
```

Take that indicator away again.

**Returns** `bool` — False when nothing was showing.

### dropTarget

```
UiCardManager.dropTarget() -> table
```

Where a drop at the cursor would land: { index, before }, in the same card index space unitAt and unitCardRect use, or null when the cursor is not over a valid target. WHICH units would move is the current selection - starting a drag selects the card and carries every other selected card with it.

**Returns** `table` — { index, before } or null.

### highlight

```
UiCardManager.highlight(index: int, style: string) -> bool
```

Raise the tutorial's own ring or arrow over a unit card. Same index space as unitAt and unitCardRect. SHARES ONE SLOT with the legacy script's point_at_card, so the two overwrite each other.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` | 0 .. unitCardCount - 1. |
| `style` | `string` | circle, arrow_down_left, arrow_down_right, arrow_up_left, arrow_up_right, new_arrow_down. |

**Returns** `bool` — False for a bad index or a card that is not there.

### isValid

```
UiCardManager.isValid() -> bool
```

The `valid` property, for callers who prefer a call.

**Returns** `bool` — True while the object is still alive.

### moveSelectionToUnit

```
UiCardManager.moveSelectionToUnit(target: Unit, before: bool) -> bool
```

Move the whole current SELECTION next to this unit's card, as the native multi-card drag does - insert, not swap, and the block comes out compacted and in its old relative order. `before` picks the side. This is the drop a rack drawing its own cards wants: it goes through the display's own reorder, so the cards and the army stay in step, where moveUnitToIndex moves the army alone. Named generals are pinned to the front and are never carried or displaced.

| Parameter | Type | Description |
| --- | --- | --- |
| `target` | `Unit` | The unit whose card the block lands beside. |
| `before` | `bool` | True to insert ahead of it, false to insert after. |

**Returns** `bool` — False for an unresolved unit, a unit with no card, or a drop that would not change the order.

### moveUnitToIndex

```
UiCardManager.moveUnitToIndex(unit: Unit, index: int) -> bool
```

SWAP this unit with the one on the card at `index`, through the synced command queue the native drag uses - a direct write would desync multiplayer and replays. Named generals are pinned to the front of the army; the engine refuses to move them or to displace them. NOT an insert, and NOT the native drag: this reaches ARMY::swap_unit_positions only, so the card display's own order is left behind and the two disagree until the rack is next rebuilt. A rack drawing its own cards wants the block move, not this.

| Parameter | Type | Description |
| --- | --- | --- |
| `unit` | `Unit` | The unit to move. |
| `index` | `int` | Destination card index, same space as unitAt. |

**Returns** `bool` — False for an unresolved unit or an index with no unit card.

### selectedGroup

```
UiCardManager.selectedGroup(index: int) -> UnitGroup?
```

The model group behind the n-th selected control group - the UI's group frame is only the card tab, everything worth reading is on the model group.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` | 0 .. selectedGroupCount - 1. |

**Returns** `UnitGroup?` — Null for a bad index or a group with no live model behind it.

### selectedUnit

```
UiCardManager.selectedUnit(index: int) -> Unit?
```

The unit behind the n-th SELECTED unit card. A card has no identity worth handing out, so this returns the unit.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` | 0 .. selectedUnitCount - 1. |

**Returns** `Unit?` — The unit, or null.

### supportArmyCard

```
UiCardManager.supportArmyCard(index: int) -> Army?
```

The army behind one support-army card. Ask the army itself whether it is selected, and army.supportOrder for the stance it is holding.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` | 0 .. supportArmyCardCount-1. |

**Returns** `Army?` — null when out of range or the card has no live army.

### unitAt

```
UiCardManager.unitAt(index: int) -> Unit?
```

The unit behind the n-th unit card, selected or not. Works in battle and on the campaign map.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` | 0 .. unitCardCount - 1. |

**Returns** `Unit?` — The unit, or null.

### unitCardRect

```
UiCardManager.unitCardRect(index: int) -> array
```

Where the n-th unit card is on screen, for drawing an overlay on top of it. The index is the CARD POOL's order - the same space as `unitAt`, and NOT a rack the script built itself; hand the unit to `unitCardRectFor` when you have one. The card itself is what moves, so this follows a drag-reorder and a garrison re-sort without the script tracking any of it.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` | 0 .. unitCardCount - 1, in the card pool's order. |

**Returns** `array` — of int - x, y, width, height in PHYSICAL pixels. Null when there is no such card.

### unitCardRectFor

```
UiCardManager.unitCardRectFor(unit: Unit) -> array
```

Where a unit's own card is on screen, found through the card rather than an index, so a rack the script laid out in its own order still gets the right rect.

| Parameter | Type | Description |
| --- | --- | --- |
| `unit` | `Unit` | The unit whose card to locate. |

**Returns** `array` — of int - x, y, width, height in PHYSICAL pixels. Null when the unit has no card.

