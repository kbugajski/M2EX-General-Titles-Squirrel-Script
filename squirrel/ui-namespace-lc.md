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

### canEndTurn

```
ui.canEndTurn() -> bool
```

Whether the turn can be ended right now - what the native end-turn button tests before it lights up: the player's turn, nobody mid-move, no battle, no diplomacy scroll, no capture choice pending, and no pre- or post-battle scroll waiting on the player. Campaign only.

**Returns** `bool` — True when the button would be lit.

### cardManager

```
ui.cardManager() -> UiCardManager
```

The card manager. Always present, in battle and on the campaign map.

**Returns** `UiCardManager` — The card manager.

### dump

```
ui.dump() -> string
```

Text tree of the live named UI elements, one "name  [x,y wxh]" per line in VIRTUAL coords, indented by depth - how you find an element's name to reach it with element().

**Returns** `string` — One line per element.

### element

```
ui.element(name: string) -> UiElement?
```

Find a UI element by name. The element must be OPEN - a name that belongs to a scroll nobody has opened reads null.

| Parameter | Type | Description |
| --- | --- | --- |
| `name` | `string` | The layout's name, e.g. "finance_scroll". |

**Returns** `UiElement?` — The element, or null.

### endTurn

```
ui.endTurn() -> bool
```

End the turn as the HUD's button does: clear the advisor, close the open dialogs, then queue the advance through the uishell so a hotseat or network game stays in step. Refused when canEndTurn is false, and answers false without ending anything when a message is still waiting on the player. Campaign only.

**Returns** `bool` — True when the advance was queued.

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

### showCharacter

```
ui.showCharacter(character: Character) -> bool
```

Raise the native character scroll. Campaign only.

| Parameter | Type | Description |
| --- | --- | --- |
| `character` | `Character` |  |

**Returns** `bool` — False when the campaign UI is not up.

### showConstruction

```
ui.showConstruction(settlement: Settlement) -> bool
```

Raise the native construction panel - the HUD's build button. Campaign only.

| Parameter | Type | Description |
| --- | --- | --- |
| `settlement` | `Settlement` |  |

**Returns** `bool` — False when the campaign UI is not up.

### showFaction

```
ui.showFaction() -> bool
```

Raise the native faction overview scroll - the HUD's faction button. Campaign only.

**Returns** `bool` — False when the campaign UI is not up.

### showFieldConstruction

```
ui.showFieldConstruction(army: Army) -> bool
```

Raise the native field-construction panel - forts and watchtowers. This is what the HUD's build button becomes when a character in the field is selected. Ask army.fieldConstructionTest first if you want to know whether it can build. Campaign only.

| Parameter | Type | Description |
| --- | --- | --- |
| `army` | `Army` |  |

**Returns** `bool` — False when the campaign UI is not up.

### showFinance

```
ui.showFinance() -> bool
```

Raise the native finance scroll. Medieval only; Rome's HUD has no such button. Campaign only.

**Returns** `bool` — False in Rome, or when the campaign UI is not up.

### showMissions

```
ui.showMissions() -> bool
```

Raise the native missions scroll. Medieval only, same as showFinance. Campaign only.

**Returns** `bool` — False in Rome, or when the campaign UI is not up.

### showRecruitment

```
ui.showRecruitment(settlement: Settlement) -> bool
```

Raise the native recruitment panel - the HUD's train button. Campaign only.

| Parameter | Type | Description |
| --- | --- | --- |
| `settlement` | `Settlement` |  |

**Returns** `bool` — False when the campaign UI is not up.

### showSettlement

```
ui.showSettlement(settlement: Settlement) -> bool
```

Raise the native settlement info scroll. Campaign only.

| Parameter | Type | Description |
| --- | --- | --- |
| `settlement` | `Settlement` |  |

**Returns** `bool` — False when the campaign UI is not up.

### toggleList

```
ui.toggleList(kind: int) -> bool
```

Raise one of the campaign list scrolls, closing it again if it is already up - what right-clicking a HUD tab does. Takes a UI.StratList value. Campaign only.

| Parameter | Type | Description |
| --- | --- | --- |
| `kind` | `int` | A UI.StratList value. |

**Returns** `bool` — False when the campaign UI is not up.

### unitScroll

```
ui.unitScroll() -> UnitInfoScroll?
```

The unit info scroll, or null while it is closed.

**Returns** `UnitInfoScroll?` — The scroll, or null.

