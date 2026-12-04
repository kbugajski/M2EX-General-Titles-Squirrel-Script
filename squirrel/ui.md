# ui

*Squirrel (house API) · namespace*

The game's own UI: find an element, ask what is selected. This reads and pokes the UI the layout files built - it cannot create any. See the ImGui surface for that.

[← index](../README.md)

## Functions

### buildingScroll

```
ui.buildingScroll() -> BuildingInfoScroll?
```

The building info scroll, or null while it is closed.

**Returns** `BuildingInfoScroll?` — The scroll, or null.

### cardManager

```
ui.cardManager() -> UiCardManager
```

The card manager. Always present, in battle and on the campaign map.

**Returns** `UiCardManager` — The card manager.

### element

```
ui.element(name: string) -> UiElement?
```

Find a UI element by name. The element must be OPEN - a name that belongs to a scroll nobody has opened reads null.

| Parameter | Type | Description |
| --- | --- | --- |
| `name` | `string` | The layout's name, e.g. "finance_scroll". |

**Returns** `UiElement?` — The element, or null.

### familyTree

```
ui.familyTree() -> FamilyTree?
```

The family tree the family scroll draws.

Unlike the info scrolls, this answers whether or not the scroll is open - the tree reports being shut by having no `root` - so it is safe to fetch once and keep. Null only when there is no campaign UI at all.

**Returns** `FamilyTree?` — The tree, or null outside the campaign map.

### settlementScroll

```
ui.settlementScroll() -> SettlementInfoScroll?
```

The settlement info scroll, or null while it is closed.

**Returns** `SettlementInfoScroll?` — The scroll, or null.

### unitScroll

```
ui.unitScroll() -> UnitInfoScroll?
```

The unit info scroll, or null while it is closed.

**Returns** `UnitInfoScroll?` — The scroll, or null.

