# FactionAttitude

*Squirrel (house API) · type*

One faction's AI stance towards one other faction: postures, priorities, diplomacy wants and the point totals behind them. Writing during the calculateLtgd hook is the intended way to steer the campaign AI.

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `allianceAgainstPoints` | `int` | read/write | How much it wants an alliance directed against this faction. |
| `alliancePoints` | `int` | read/write | How much it wants to be allied. |
| `atWar` | `bool` | read/write | The AI's own record of being at war. Rewritten from the diplomacy state every assessment. |
| `defendPriority` | `int` | read/write | How badly it wants that defensive posture. |
| `defendType` | `int` | read/write | 0 minimal, 1 normal, 2 raid, 3 frontline, 4 fortified, 5 in depth. |
| `defensePoints` | `int` | read/write | How likely this faction is to succeed in invading us. `defendType` is derived from this. |
| `desirePoints` | `int` | read/write | How much it wants this faction's territory. |
| `generation` | `int` | read-only | The slot's reuse counter; 0 for the id-addressed types. Together with index it is the reference's whole identity, and it is what makes a stale reference detectable after the slot is handed to a different object. |
| `index` | `int` | read-only | The object's slot in its verification table. For the id-addressed types (Faction, Region) this is the id itself. |
| `invadePriority` | `int` | read/write | How badly it wants to invade. Organic band roughly 250-800; the strategy director hands its single attack slot to the highest. |
| `invasionPoints` | `int` | read/write | How good an idea invading looks. `invasionType` is derived from this. |
| `invasionType` | `int` | read/write | 0 build up, 1 immediate, 2 raids, 3 opportunistic, 4 start planning, 5 do not invade. |
| `mayForceInvade` | `bool` | read/write | Whether a naval or forced invasion may overwrite the computed stance. Medieval II only; reads false in Rome. |
| `mustInvade` | `bool` | read/write | Set when the invasion happens this turn regardless of the strength test. |
| `offersProtection` | `bool` | read/write | Whether it wants to offer protectorate status. |
| `valid` | `bool` | read-only | True while the object this reference names is still alive. Every other member of a dead reference reads null; reading one is never an error. |
| `wantsAlliance` | `bool` | read/write | Whether it wants an alliance. |
| `wantsPeace` | `bool` | read/write | Whether it wants a ceasefire. |
| `wantsProtection` | `bool` | read/write | Whether it wants to become a protectorate. |

## Methods

### isValid

```
FactionAttitude.isValid() -> bool
```

The `valid` property, for callers who prefer a call.

**Returns** `bool` — True while the object is still alive.

