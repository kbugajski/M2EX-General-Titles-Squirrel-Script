# Port

*Squirrel (house API) · type*

A port's land section. Addressed by its tile; the dock is a separate object on a separate tile.

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `army` | `Army?` | read-only | The fleet docked in the port. |
| `blockadingArmy` | `Army?` | read/write | The fleet blockading the port. Writing it starts a blockade. |
| `cultureId` | `int` | read-only | Whose port model is used. |
| `generation` | `int` | read-only | The slot's reuse counter; 0 for the id-addressed types. Together with index it is the reference's whole identity, and it is what makes a stale reference detectable after the slot is handed to a different object. |
| `index` | `int` | read-only | The object's slot in its verification table. For the id-addressed types (Faction, Region) this is the id itself. |
| `isBlockaded` | `bool` | read-only | Whether a fleet is blockading the dock or an army is picketing the land section. |
| `level` | `int` | read-only | Which tier of port this is - an `Enum.PortLevel` value. Tracks the port building's own level. |
| `owner` | `Faction?` | read/write | Who controls the port. Writing it runs the engine's handover. |
| `regionId` | `int` | read-only | The region the port is in. |
| `settlement` | `Settlement?` | read/write | The settlement the port belongs to. |
| `turnsBlocked` | `int` | read/write | How long the blockade has run. Writing it re-arms the existing blockade. |
| `valid` | `bool` | read-only | True while the object this reference names is still alive. Every other member of a dead reference reads null; reading one is never an error. |
| `x` | `int` | read-only | The port's tile x. |
| `y` | `int` | read-only | The port's tile y. |

## Methods

### dockX

```
Port.dockX() -> table?
```

Where the port's dock sits, as a {x, y} table. Every port has one, fishing villages included - read `level` to tell them apart.

**Returns** `table?`

### isValid

```
Port.isValid() -> bool
```

The `valid` property, for callers who prefer a call.

**Returns** `bool` — True while the object is still alive.

