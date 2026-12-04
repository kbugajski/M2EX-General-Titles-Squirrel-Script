# BuildingInfoScroll

*Squirrel (house API) · type*

The building info scroll, while it is open. Reads null when it is not.

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `building` | `Building?` | read-only | The building the scroll is about, when it is one that already stands. |
| `buildingType` | `BuildingType?` | read-only | The EDB record the scroll is previewing. Null whenever `building` answers, and null for the browser's per-LEVEL preview - a level record carries no pointer back to the chain that owns it, so there is nothing to name. |
| `generation` | `int` | read-only | The slot's reuse counter; 0 for the id-addressed types. Together with index it is the reference's whole identity, and it is what makes a stale reference detectable after the slot is handed to a different object. |
| `index` | `int` | read-only | The object's slot in its verification table. For the id-addressed types (Faction, Region) this is the id itself. |
| `settlement` | `Settlement?` | read-only | The settlement the scroll is about - the one that owns the building, or the one whose construction options are being browsed. Answers in both cases. |
| `valid` | `bool` | read-only | True while the object this reference names is still alive. Every other member of a dead reference reads null; reading one is never an error. |

## Methods

### isValid

```
BuildingInfoScroll.isValid() -> bool
```

The `valid` property, for callers who prefer a call.

**Returns** `bool` — True while the object is still alive.

