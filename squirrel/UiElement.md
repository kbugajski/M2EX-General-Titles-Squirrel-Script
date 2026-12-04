# UiElement

*Squirrel (house API) · type*

A node in the game's own (non-ImGui) UI tree: a scroll, a frame, a button, a string. Held as a name path rather than a pointer, so it survives its scroll closing and reopening and reads null while it is shut - never dangling.

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `childCount` | `int` | read-only | How many children this element has. Read-only - the count is the child array's, and writing it would only desynchronise the two. |
| `generation` | `int` | read-only | The slot's reuse counter; 0 for the id-addressed types. Together with index it is the reference's whole identity, and it is what makes a stale reference detectable after the slot is handed to a different object. |
| `height` | `int` | read/write | Height in UI pixels. A negative height is refused. |
| `index` | `int` | read-only | The object's slot in its verification table. For the id-addressed types (Faction, Region) this is the id itself. |
| `name` | `string` | read-only | The name the layout file gives this element, or "" for the many that are unnamed. Only named elements can be found by `ui.element()`. |
| `valid` | `bool` | read-only | True while the object this reference names is still alive. Every other member of a dead reference reads null; reading one is never an error. |
| `width` | `int` | read/write | Width in UI pixels. A negative width is refused. |
| `x` | `int` | read/write | Screen x of the element's top-left, as rendered. Writing it moves the element and its children so that the rendered position lands on the value written. The engine recomputes rendered positions from the parent chain, so an element inside a scroll follows the scroll again the next time the scroll moves. |
| `y` | `int` | read/write | Screen y of the element's top-left. Same rules as `x`. |

## Methods

### child

```
UiElement.child(index: int) -> UiElement?
```

A child element by index.

| Parameter | Type | Description |
| --- | --- | --- |
| `index` | `int` | 0 .. childCount - 1. |

**Returns** `UiElement?` — The child, or null when out of range.

### isValid

```
UiElement.isValid() -> bool
```

The `valid` property, for callers who prefer a call.

**Returns** `bool` — True while the object is still alive.

### press

```
UiElement.press() -> bool
```

Press the element, as a mouse click would. Goes through the element's real handlers - a button flips its selected state, fires the `ButtonPressed` trigger and runs its action - so it does what clicking does, minus the keyboard-focus and drag bookkeeping a real click also moves around. Only meaningful on things that respond to a click.

**Returns** `bool` — False when the element is not on screen and taking input, in which case nothing was pressed.

