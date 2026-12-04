# FactionDiplomacy

*Squirrel (house API) · type*

What one faction thinks of another. Directed - read both directions for the symmetric picture.

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `assistFailures` | `int` | read-only | Times aid was promised and not delivered. |
| `assists` | `int` | read-only | Times the first came to the second's aid. |
| `balance` | `int` | read/write | Net denari the second owes the first. The engine only offers a delta, so the setter applies the difference. |
| `emptyThreats` | `int` | read-only | Threats made and not followed through. |
| `generation` | `int` | read-only | The slot's reuse counter; 0 for the id-addressed types. Together with index it is the reference's whole identity, and it is what makes a stale reference detectable after the slot is handed to a different object. |
| `hasMilitaryAccess` | `bool` | read/write | Whether the first may march through the second's territory. Writing also arms the escape window. |
| `hasTradeRights` | `bool` | read-only | Whether the two have trade rights. Set it with Campaign.setStance. |
| `index` | `int` | read-only | The object's slot in its verification table. For the id-addressed types (Faction, Region) this is the id itself. |
| `isKnown` | `bool` | read/write | Whether the two have met. Writing true introduces them; they cannot be un-introduced. |
| `isProtectorate` | `bool` | read-only | Whether the first is the second's protectorate. Set it with Campaign.setStance. |
| `isTrustworthy` | `bool` | read/write | Whether the first still trusts the second. One-way: it can be lost, not regained. |
| `lastMeetingSucceeded` | `bool` | read-only | Whether the last talks ended in agreement. |
| `leaveTerritoryTimer` | `int` | read-only | Turns left to leave the second's land after access was revoked. |
| `previousState` | `int` | read-only | The stance before the current one: 0 allied, 100 suspicious, 200 neutral, 400 hostile, 600 at war. |
| `protectoratePayment` | `int` | read/write | Protectorate denari paid this turn. |
| `standing` | `float` | read/write | How much the first likes the second, -1.0 to 1.0, clamped to the database's range on write. Medieval II only. |
| `state` | `int` | read/write | The current stance, same five values. Prefer Campaign.setStance - a write here moves the number without the message, the ally cascade or the AI's reaction. |
| `successfulMeetings` | `int` | read-only | Meetings that ended in agreement. |
| `treatiesBroken` | `int` | read-only | How many treaties the first has BROKEN with the second. |
| `tributePerTurn` | `int` | read/write | Denari of tribute received each turn. |
| `tributeTurnsLeft` | `int` | read/write | Turns of tribute left to pay. |
| `turnsAllied` | `int` | read-only | Total turns spent allied. |
| `turnsAsProtectorate` | `int` | read-only | Turns as a protectorate. Medieval II only. |
| `turnsAtCurrentStance` | `int` | read-only | Turns at the current stance. Medieval II only; 0 in Rome. |
| `turnsAtWar` | `int` | read-only | Total turns spent at war. |
| `turnsSinceCeasefire` | `int` | read/write | Turns since an agreed ceasefire. Writing 0 resets it. Medieval II only. |
| `turnsSinceLastMeeting` | `int` | read-only | Rounds since the two last talked. |
| `turnsSinceMapInfoTrade` | `int` | read/write | Rounds since the first last got map information from the second. Writing 0 stamps a fresh trade; any other value is refused. |
| `turnsWithMilitaryAccess` | `int` | read-only | Turns with military access. Medieval II only. |
| `turnsWithTradeRights` | `int` | read-only | Turns with trade rights. Medieval II only. |
| `valid` | `bool` | read-only | True while the object this reference names is still alive. Every other member of a dead reference reads null; reading one is never an error. |
| `validThreats` | `int` | read-only | Threats made and kept. |
| `winsInBattle` | `int` | read-only | Battles the first has won against the second. |

## Methods

### isValid

```
FactionDiplomacy.isValid() -> bool
```

The `valid` property, for callers who prefer a call.

**Returns** `bool` — True while the object is still alive.

