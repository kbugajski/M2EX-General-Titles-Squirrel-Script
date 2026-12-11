# FactionRecord

*Squirrel (house API) · type*

A faction's descr_sm_factions record. Addressed by faction id and alive for the whole process, including for factions that are not in the campaign. Everything on it is database state, not campaign state: it is NOT saved, so every edit has to be re-applied after a load.

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `canBuildSiegeTowers` | `bool` | read/write | Whether the faction can build siege towers. M2 only. |
| `canHavePrincess` | `bool` | read/write | Whether the faction gets princesses. M2 only. |
| `canHomeless` | `bool` | read/write | Whether the faction may exist with zero settlements without becoming a horde. Resets on reload unless descr_sm_factions has can_homeless yes. |
| `canHorde` | `bool` | read/write | Whether the faction hordes when it loses its last settlement. |
| `canSap` | `bool` | read/write | Whether the faction can sap walls. |
| `canTransmitPlague` | `bool` | read/write | Whether the faction's armies carry and suffer the plague. M2 only. |
| `cultureId` | `int` | read/write | The record's culture index. Writing moves the record, the live faction built from it and the culture's faction list together - the same operation as Faction.cultureId, entered from the database side. Unit and building ownership were resolved at load and existing settlements, forts and ports keep their models, so only what is built afterwards uses the new culture. |
| `disbandToPools` | `bool` | read/write | Whether disbanded units return to the recruitment pools. M2 only. |
| `displayName` | `string` | read-only | The faction's name as shown to the player. Empty when the faction has no localised entry. |
| `factionId` | `int` | read-only | The faction id this record belongs to. |
| `generation` | `int` | read-only | The slot's reuse counter; 0 for the id-addressed types. Together with index it is the reference's whole identity, and it is what makes a stale reference detectable after the slot is handed to a different object. |
| `hasFamilyTree` | `bool` | read/write | Whether the faction has a family tree. M2 only. |
| `hordeMaxPercentStack` | `int` | read/write | Largest percentage of a stack the horde fills, 0-100. |
| `hordeMaxUnits` | `int` | read/write | Most units created when this faction hordes. |
| `hordeMinNamedCharacters` | `int` | read/write | Fewest named characters a horde keeps. |
| `hordeMinUnits` | `int` | read/write | Fewest units created when this faction hordes. |
| `hordePopPerUnit` | `int` | read/write | Settlement population per horde unit. Must be positive - it is a divisor. |
| `hordeReductionPerHorde` | `int` | read/write | How much the maximum drops each time the faction hordes again. |
| `inCustomBattles` | `int` | read/write | Non-zero when the faction can be picked in a custom battle. |
| `index` | `int` | read-only | The object's slot in its verification table. For the id-addressed types (Faction, Region) this is the id itself. |
| `isBarbarian` | `bool` | read/write | The descr_sm_factions barbarian flag. |
| `isEastern` | `bool` | read/write | The descr_sm_factions eastern flag. |
| `isRoman` | `bool` | read/write | The descr_sm_factions roman flag. |
| `isSlave` | `bool` | read/write | The descr_sm_factions slave flag - NOT the campaign's one true slave faction, which is fixed at database open. |
| `logoIndex` | `int` | read/write | UI logo index. Resets on reload. |
| `name` | `string` | read/write | The internal faction name from descr_sm_factions.txt. Writing it breaks every data file and script that still names the old one. |
| `periodsBlockedInCustomBattles` | `int` | read/write | Bitmask of the unit-availability periods the faction may NOT be picked in. Medieval II only. |
| `prefersNavalInvasions` | `int` | read/write | How strongly the campaign AI favours invading by sea. |
| `primaryBlue` | `int` | read/write | Primary colour blue channel, 0-255. Resets on reload. |
| `primaryGreen` | `int` | read/write | Primary colour green channel, 0-255. Resets on reload. |
| `primaryRed` | `int` | read/write | Primary colour red channel, 0-255. Resets on reload. |
| `religionId` | `int` | read/write | The faction's DEFAULT religion index, -1 for none - a live faction's current religion is Faction.religionId. Medieval II only. |
| `secondaryBlue` | `int` | read/write | Secondary colour blue channel, 0-255. Resets on reload. |
| `secondaryGreen` | `int` | read/write | Secondary colour green channel, 0-255. Resets on reload. |
| `secondaryRed` | `int` | read/write | Secondary colour red channel, 0-255. Resets on reload. |
| `shadowedByFactionId` | `int` | read/write | The faction id that shadows this one, -1 for none. |
| `shadowsFactionId` | `int` | read/write | The faction id this one shadows, -1 for none. |
| `smallLogoIndex` | `int` | read/write | Small UI logo index. Resets on reload. |
| `spawnedByFactionId` | `int` | read/write | The faction id this one is spawned by, -1 for none. |
| `spawnsOnRevoltId` | `int` | read/write | The faction id spawned when this one revolts, -1 for none. |
| `standardIndex` | `int` | read/write | Which banner set this faction flies, -1 for none. Resets on reload - Faction.setBannerFrom is the saved way to change a faction's whole identity. |
| `teutonicSuccession` | `bool` | read/write | Whether the faction uses elective (teutonic) succession. M2 only. |
| `triumphValue` | `int` | read/write | The faction's triumph weight. |
| `valid` | `bool` | read-only | True while the object this reference names is still alive. Every other member of a dead reference reads null; reading one is never an error. |

## Methods

### isValid

```
FactionRecord.isValid() -> bool
```

The `valid` property, for callers who prefer a call.

**Returns** `bool` — True while the object is still alive.

### setBattleModel

```
FactionRecord.setBattleModel(model: string, characterType: int) -> bool
```

Set the battle model this faction's generals or named characters use.

| Parameter | Type | Description |
| --- | --- | --- |
| `model` | `string` | a battle model name. |
| `characterType` | `int` | general or named character only. |

**Returns** `bool`

### setStratModel

```
FactionRecord.setStratModel(model: string, characterType: int, level: int) -> bool
```

Set the campaign-map model this faction uses for one character type at one rank level. Levels beyond what descr_character.txt declares are refused.

| Parameter | Type | Description |
| --- | --- | --- |
| `model` | `string` | a strat model name. |
| `characterType` | `int` |  |
| `level` | `int` | 0-based rank level. |

**Returns** `bool` — false for an unknown model or an undeclared level.

