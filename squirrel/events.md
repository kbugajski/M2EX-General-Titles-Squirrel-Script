# events

*Squirrel (house API) · namespace*

Event registration. `events.on(name, fn)` attaches a handler to one engine event; handlers compose, run in registration order, and one that throws is logged and does not stop the others. Two families share this table and a script author does not need to care which is which: the engine's own trigger events, which hand the handler a payload object whose fields are read by name, and the hand-placed lifecycle hooks, which have their own argument lists.

[← index](../README.md)

## Functions

### clear

```
events.clear()
```

Drops every handler registered on this table. Used by script_reload; a per-handler off() is WP3.0's design work.

### on

```
events.on(name: string, handler: function)
```

Registers a handler for one event. Throws on an unknown name - a typo is silence forever otherwise.

| Parameter | Type | Description |
| --- | --- | --- |
| `name` | `string` | The event name, as listed on this page. Engine trigger tokens are spelled without an "on" prefix. |
| `handler` | `function` | Called with the event's arguments. A trigger event passes one payload object; a lifecycle hook passes its own arguments. |

## Events

### AbandonShowMe

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### AcceptBribe

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### AcquiredAncillary

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### AcquisitionMission

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### AddedToBuildingQueue

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### AddedToTrainingQueue

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### AdviceSupressed

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### AgentCreated

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### ArmyTakesCrusadeTarget

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### AssassinCaughtAttackingPope

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### AssassinationMission

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### BattleAiCommenced

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### BattleArmyHalfDestroyed

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### BattleArmyRouted

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### BattleArmyTired

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### BattleBattleGatesDestroyedByEngine

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### BattleConflictPhaseCommenced

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### BattleDelayPhaseCommenced

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### BattleDeploymentPhaseCommenced

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### BattleDominatingPlaza

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### BattleEnemyArmyHalfDestroyed

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### BattleEnemyAttacksSettlementBuilding

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### BattleEnemySiegeEngineDestroyed

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### BattleEnemyUnitAttacksPlayerUnit

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### BattleEnemyUnitGoesBerserk

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### BattleEnemyUnitRouts

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### BattleEngineUnmanned

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### BattleFinished

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### BattleGatesAttackedByEnemyEngine

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### BattleGatesAttackedByEngine

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### BattleGatesAttackedByPlayerEngine

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### BattleGeneralKilled

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### BattleGeneralRouted

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### BattlePlayerArmyHalfDestroyed

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### BattlePlayerAttacksSettlementBuilding

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### BattlePlayerSiegeEngineDestroyed

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### BattlePlayerUnderAttackIdle

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### BattlePlayerUnitAttacksEnemyUnit

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### BattlePlayerUnitGoesBerserk

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### BattlePlayerUnitRouts

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### BattleReinforcementsArrive

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### BattleSiegeEngineDestroyed

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### BattleSiegeEngineDocksWall

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### BattleSpySuccess

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### BattleStopsWinningPlaza

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### BattleTideofBattle

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### BattleUnitGoesBerserk

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### BattleUnitRouts

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### BattleWallsBreachedByEngine

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### BattleWallsCaptured

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### BattleWinningCombat

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### BattleWinningPlaza

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### BecomesFactionHeir

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### BecomesFactionLeader

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### Birth

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### BriberyMission

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### BrotherAdopted

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### BuildingCompleted

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### BuildingDestroyed

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### ButtonPressed

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### CapturedCharacterRansomed

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### CapturedCharacterReleased

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### CardinalPromoted

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### CardinalRemoved

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### CeasedFactionHeir

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### CeasedFactionLeader

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### CharacterAttacksCrusadingGeneral

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### CharacterBecomesAFather

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### CharacterComesOfAge

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### CharacterDamagedByDisaster

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### CharacterMarries

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### CharacterMarriesPrincess

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### CharacterNearHeretic

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### CharacterNearWitch

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### CharacterPanelOpen

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### CharacterSelected

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### CharacterTurnEnd

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### CharacterTurnEndInSettlement

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### CharacterTurnStart

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### CityRebels

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### CityRiots

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### CitySacked

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### CollegeOfCardinalsPanelOpen

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### ConstructionPanelOpen

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### CrusadeCalled

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### CrusadeEnds

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### DeclineAutomatedSettlementManagement

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### Demeanour

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### DenouncementMission

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### DiplomacyMission

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### DiplomacyPanelOpen

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### DiplomatSelected

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### DiplomaticStandingPanelOpen

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### Disaster

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### DishonestTransgression

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### EnemyCharacterSelected

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### EscPressed

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### EventCounter

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### ExecutesASpyOnAMission

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### ExecutesAnAssassinOnAMission

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### ExterminatePopulation

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### FactionAllianceDeclared

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### FactionBreakAlliance

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### FactionDestroyed

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### FactionExcommunicated

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### FactionLeaderPrisonersRansomedCaptive

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### FactionLeaderPrisonersRansomedCaptor

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### FactionNewCapital

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### FactionSummaryPanelOpen

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### FactionTradeAgreementMade

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### FactionTurnEnd

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### FactionTurnStart

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### FactionWarDeclared

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### FamilyTreePanelOpen

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### FatherDiesNatural

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### FinancesPanelOpen

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### Forgiveness

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### GameReloaded

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### GeneralAbandonCrusade

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### GeneralArrivesCrusadeTargetRegion

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### GeneralAssaultsGeneral

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### GeneralAssaultsResidence

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### GeneralCaptureResidence

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### GeneralCaptureSettlement

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### GeneralDevastatesTile

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### GeneralJoinCrusade

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### GeneralPrisonersRansomedCaptive

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### GeneralPrisonersRansomedCaptor

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### GeneralTakesCrusadeTarget

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### GiveMoney

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### GiveSettlement

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### GovernorAgentCreated

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### GovernorBuildingCompleted

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### GovernorBuildingDestroyed

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### GovernorCityRebels

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### GovernorCityRiots

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### GovernorPlugInCompleted

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### GovernorThrowGames

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### GovernorThrowRaces

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### GovernorUnitTrained

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### GuildDestroyed

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### GuildUpgraded

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### HireMercenaries

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### HireMercenariesPanelOpen

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### HordeFormed

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### Idle

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### IncomingMessage

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### InquisitorAppointed

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### Insurrection

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### InterFactionMarriage

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### LeaderDestroyedFaction

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### LeaderMissionFailed

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### LeaderMissionSuccess

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### LeaderOrderedAssassination

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### LeaderOrderedBribery

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### LeaderOrderedDiplomacy

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### LeaderOrderedSabotage

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### LeaderOrderedSpyingMission

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### LesserGeneralOfferedForAdoption

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### MarriageAllianceOffered

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### MarriageAlliancePossible

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### MarriageMission

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### MessageClosed

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### MessageOpen

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### MissionFinished

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### MultiTurnMove

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### NavalAutoResolvePanelOpen

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### NavalPreBattleScrollAdviceRequested

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### NewAdmiralCreated

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### NewTurnStart

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### ObjSeen

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### OccupySettlement

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### OfferedForAdoption

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### OfferedForMarriage

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### PlugInCompleted

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### PopeAcceptsCrusadeTarget

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### PopeElected

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### PopeRejectsCrusadeTarget

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### PostBattle

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### PreBattle

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### PreBattlePanelOpen

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### PreBattleScrollAdviceRequested

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### PreBattleWithdrawal

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### PreFactionTurnStart

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### PriestBecomesHeretic

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### RecruitmentPanelOpen

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### RefuseBribe

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### RequestBuildingAdvice

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### RequestMercenariesAdvice

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### RequestTrainingAdvice

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### SabotageMission

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### SackSettlement

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### ScriptedAdvice

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### ScrollAdviceRequested

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### ScrollClosed

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### ScrollOpened

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### SettlementConverted

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### SettlementPanelOpen

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### SettlementScrollAdviceRequested

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### SettlementSelected

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### SettlementTurnEnd

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### SettlementTurnStart

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### SettlementUpgraded

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### ShortcutTriggered

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### SiegeEquipmentCompleted

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### SpyMission

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### SufferAcquisitionAttempt

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### SufferAssassinationAttempt

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### SufferDenouncementAttempt

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### SufferMarriageAttempt

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### TileSeen

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### TradePanelOpen

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### Transgression

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### UIElementVisible

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### UngarrisonedFort

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### UngarrisonedSettlement

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### UnitDisbanded

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### UnitTrained

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### UnitsDesertCrusade

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### UpdateAttitude

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### VotedForPope

Engine trigger event. The handler takes one payload argument; the fields this event carries are readable off it by name, and a field it does not carry reads null.

### aiTurn

A faction's campaign AI has been initialised for the turn and is about to make its decisions. The AI object is handed over as a borrowed, writable view that dies when the handler returns.

### battleTick

One battle simulation tick. Hot: runs many times a second for the length of a battle.

### calculateLtgd

The long-term goal director has finished reading its per-turn parameters. Handed over as a borrowed, writable view that dies when the handler returns.

### calculateUnitValue

The engine is scoring how strong a unit type is for the campaign AI: recruitment choices, army strength, balance of power, the pre-battle odds text. Return a replacement value or nil. Not used by autoresolve.

### campaignMapLoaded

The campaign map is open and its models and textures are loaded. Fires EVERY time the strat map opens, including the return from a battle - anything stamped onto a model has to be restamped here.

### campaignTick

One campaign-map simulation tick. Hot: this runs many times a second while the campaign map is up, and does not run during a battle.

### characterClicked

The player clicked a campaign-map tile that has a character on it. Fires before clickAtTile, and fires whether or not the character is the one that ends up selected.

### characterDied

A campaign-map character is being destroyed, for any reason. The reference is still live inside the handler and dead immediately after.

### characterSwitchFaction

A character is about to change faction: bribery, defection, marriage, or a faction dying. The character still belongs to the old faction inside the handler.

### clickAtTile

The player clicked the campaign map; the arguments are the tile the click resolved to.

### createSaveFile

A campaign save is being written. Return an array of paths to files the handler has already written; their contents are embedded in the save and handed back to loadSaveFile.

### deviceLost

The graphics device is about to be reset or resized; drop anything holding a device resource.

### deviceReset

The graphics device has been reset or resized; device resources can be rebuilt.

### draw

Once per rendered frame, inside the open ImGui frame. The only place ImGui calls are legal.

### endSiege

A siege has ended, with any outcome. The arguments are the besieged place's map coordinates.

### exitToMenu

A campaign is being left for the main menu.

### factionDied

A faction has been eliminated. Fires before its armies and settlements are handed on.

### factionSymbolSelect

The player clicked a faction's symbol on the faction-selection screen.

### fortificationLevel

The engine is deciding what fortification a besieged settlement has, which is what decides the siege equipment the attacker can build. Return (level, isCastle) to override, nil to leave it. Only the level is consumed; the second value is accepted but has no effect.

### gameDbsRead

Legacy alias for unitDbParsed; fires immediately before it, at the same site. Both names are kept for scripts written against older versions.

### gameInit

The game has reached the main menu; every database has been read.

### loadSaveFile

A campaign save carrying embedded script files is being loaded. The argument is an array of paths to those files, extracted to a scratch directory; they are deleted after the handler returns, so read them now.

### loadingFonts

The ImGui backend has just (re)built its device objects and font atlas; add custom fonts here.

### newGameLoaded

A brand new campaign's world data has been built. Loading a save does not come through here - the GameReloaded trigger event is that path's signal.

### newGameStart

The Start Campaign button was pressed. Nothing is loaded yet - no world, no map, no factions.

### pluginLoad

The scripting runtime has finished loading the entry script. Registries are in scope; there is no game yet.

### removeFromUnitQueue

A unit is being taken off a settlement's recruitment queue, for any reason. The item is a borrowed view and is gone by the time the handler returns.

### selectWorldpkgdesc

The engine has picked a battle-map settlement package. Return a different package name to override it, or nil to leave it. A name outside the chosen package's group is ignored.

### setProductionControllers

A faction's production priorities are computed and about to be pushed to its per-region production controllers. Borrowed, writable view; dies when the handler returns.

### spawnArmy

An army has been created by the spawn_army campaign-script command.

### startSiege

A siege has begun. The arguments are the besieged place's map coordinates.

### turnChanged

A new campaign turn has begun; the argument is the new turn number.

### unitDbParsed

Every unit record has been read from export_descr_unit.txt and nothing derived from them has run yet. Register new unit types here: the buildings DB is parsed after this and resolves unit names against what this hook left behind.

### unloadCampaign

The world has just been torn down: exiting to the menu, starting a new campaign, or loading a save. Every reference a script is holding is dead after this.

