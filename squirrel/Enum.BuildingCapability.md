# Enum.BuildingCapability

*Squirrel (house API) · namespace*

The effects a building can grant, as spelled in `export_descr_buildings`. Indexes the engine's CAPABILITY_TYPE table.

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `amplifyReligionLevel` | `int` | constant | Multiplier applied to the region's total religion level. |
| `archerBonus` | `int` | constant | Experience granted to archers recruited here. |
| `armour` | `int` | constant | Armour upgrade level granted to units recruited here. |
| `buildingIncomeBonus` | `int` | constant | % scale on income_bonus (flat building income). |
| `cavalryBonus` | `int` | constant | Experience granted to cavalry recruited here. |
| `constructionCostBonusDefensive` | `int` | constant | Percentage discount on defensive building construction. |
| `constructionCostBonusMilitary` | `int` | constant | Percentage discount on military building construction. |
| `constructionCostBonusOther` | `int` | constant | Percentage discount on all other building construction. |
| `constructionCostBonusReligious` | `int` | constant | Percentage discount on religious building construction. |
| `constructionCostBonusStone` | `int` | constant | Percentage discount on stone building construction. |
| `constructionCostBonusWooden` | `int` | constant | Percentage discount on wooden building construction. |
| `constructionTimeBonus` | `int` | constant | % faster, applies to ALL buildings (unified counterpart to the per-classification % set). |
| `constructionTimeBonusDefensive` | `int` | constant | Percentage reduction in defensive building construction time. |
| `constructionTimeBonusMilitary` | `int` | constant | Percentage reduction in military building construction time. |
| `constructionTimeBonusOther` | `int` | constant | Percentage reduction in all other building construction time. |
| `constructionTimeBonusReligious` | `int` | constant | Percentage reduction in religious building construction time. |
| `constructionTimeBonusStone` | `int` | constant | Percentage reduction in stone building construction time. |
| `constructionTimeBonusWooden` | `int` | constant | Percentage reduction in wooden building construction time. |
| `constructionTurnReduction` | `int` | constant | Flat -N turns, applies to ALL buildings. |
| `constructionTurnReductionDefensive` | `int` | constant | Construction turn reduction defensive. |
| `constructionTurnReductionMilitary` | `int` | constant | Construction turn reduction military. |
| `constructionTurnReductionOther` | `int` | constant | Construction turn reduction other. |
| `constructionTurnReductionReligious` | `int` | constant | Construction turn reduction religious. |
| `constructionTurnReductionStone` | `int` | constant | Construction turn reduction stone. |
| `constructionTurnReductionWooden` | `int` | constant | Construction turn reduction wooden. |
| `corruptionBonus` | `int` | constant | Reduces corruption % (positive = less corruption). |
| `distanceCapitalBonus` | `int` | constant | Reduces effective distance-to-capital (order + corruption). |
| `farmIncomeBonus` | `int` | constant | % scale on SIF_FARMS, no pop-growth coupling. |
| `farmingLevel` | `int` | constant | Farming level; scales the region's food production. |
| `fireRisk` | `int` | constant | Modifier to the settlement's fire risk. |
| `foodReserves` | `int` | constant | Flat +N turns to siege endurance. |
| `freeUpkeep` | `int` | constant | Number of units the settlement supports at no upkeep cost. |
| `freeUpkeepAnimal` | `int` | constant | UC_HANDLER free upkeep. |
| `freeUpkeepCavalry` | `int` | constant | UC_CAVALRY only. |
| `freeUpkeepInfantry` | `int` | constant | UC_INFANTRY only. |
| `freeUpkeepSiege` | `int` | constant | UC_SIEGE only. |
| `gateDefences` | `int` | constant | Defensive strength of the gatehouse. |
| `gateStrength` | `int` | constant | Hit points of the settlement's gates. |
| `gunBonus` | `int` | constant | Experience granted to gunpowder units recruited here. |
| `happinessBonus` | `int` | constant | Flat public-order bonus from happiness. |
| `heavyCavalryBonus` | `int` | constant | Experience granted to heavy cavalry recruited here. |
| `incRecruitLimitBonus` | `int` | constant | Flat +N to recruit pool max cap. |
| `incRecruitPoolBonus` | `int` | constant | % bonus to recruit pool replenishment rate. |
| `incomeBonus` | `int` | constant | Flat income the building generates each turn. |
| `lawBonus` | `int` | constant | Flat public-order bonus from law. |
| `mineIncomeBonus` | `int` | constant | % scale on mining income. |
| `mineResource` | `int` | constant | Mining level; scales income from the region's mineable resources. |
| `navyBonus` | `int` | constant | Experience granted to ships recruited here. |
| `orderBonusFine` | `int` | constant | +N% public order (positive = better order). |
| `popeApproval` | `int` | constant | Papal standing gained while the building stands. |
| `popeDisapproval` | `int` | constant | Papal standing lost while the building stands. |
| `populationGrowthBonus` | `int` | constant | Percentage bonus to settlement population growth. |
| `populationGrowthBonusFine` | `int` | constant | +N% pop growth (positive = more growth). |
| `populationHealthBonus` | `int` | constant | Percentage bonus to public health. |
| `populationLoyaltyBonus` | `int` | constant | Flat bonus to settlement loyalty. |
| `populationSqualorBonus` | `int` | constant | Signed; +/- squalor (mirror of governor Squalor trait). |
| `populationUnrestBonus` | `int` | constant | Signed; +/- turmoil (mirror of governor Unrest trait). |
| `publicSecurityBonus` | `int` | constant | % reduction to enemy spy/assassin action success vs this settlement. |
| `recruitmentCostBonusNaval` | `int` | constant | Percentage discount on recruiting ships. |
| `recruitmentSlots` | `int` | constant | Extra recruitment queue slots the settlement gets. |
| `recruitsCostBonusAnimal` | `int` | constant | % off UC_HANDLER recruit cost (elephants etc.). |
| `recruitsCostBonusArtillery` | `int` | constant | Recruits cost bonus artillery. |
| `recruitsCostBonusCavalry` | `int` | constant | Recruits cost bonus cavalry. |
| `recruitsCostBonusHeavyInfantry` | `int` | constant | Recruits cost bonus heavy infantry. |
| `recruitsCostBonusLightInfantry` | `int` | constant | Recruits cost bonus light infantry. |
| `recruitsCostBonusMissile` | `int` | constant | Recruits cost bonus missile. |
| `recruitsExpBonus` | `int` | constant | Experience chevrons granted to units recruited here. |
| `recruitsMoraleBonus` | `int` | constant | Flat morale bonus for units recruited here. |
| `religionLevel` | `int` | constant | Amount of the owner's religion the building spreads in its region. |
| `religiousUnrestBonus` | `int` | constant | Reduces religious unrest. |
| `retrainCostBonus` | `int` | constant | Percentage discount on retraining. |
| `roadLevel` | `int` | constant | Road level available in the region. |
| `siegeImmune` | `int` | constant | Siege immune. |
| `stageGames` | `int` | constant | Games the settlement can stage, for the public-order bonus. |
| `stageRaces` | `int` | constant | Races the settlement can stage, for the public-order bonus. |
| `taxableIncomeBonus` | `int` | constant | Percentage bonus to taxable income. |
| `towerLevel` | `int` | constant | Level of the settlement's towers. |
| `tradeBaseIncomeBonus` | `int` | constant | Flat bonus to the settlement's base trade income. |
| `tradeFleet` | `int` | constant | Number of extra trade fleets the settlement supports. |
| `tradeLevelBonus` | `int` | constant | Percentage bonus to trade income. |
| `tradingIncomeBonus` | `int` | constant | % scale on trade income. |
| `trainingAgentsBonus` | `int` | constant | % off agent recruit cost (mirror of governor TrainingAgents). |
| `trainingUnitsBonus` | `int` | constant | % off unit recruit cost (mirror of governor TrainingUnits). |
| `upgradeBodyguard` | `int` | constant | Upgrades the bodyguard unit of generals recruited here. |
| `wallLevel` | `int` | constant | Level of the settlement's walls. |
| `weaponArtilleryGunpowder` | `int` | constant | Weapon upgrade level for gunpowder artillery. |
| `weaponArtilleryMechanical` | `int` | constant | Weapon upgrade level for mechanical artillery. |
| `weaponMeleeBlade` | `int` | constant | Weapon upgrade level for bladed melee weapons. |
| `weaponMeleeSimple` | `int` | constant | Weapon upgrade level for simple melee weapons. |
| `weaponMissileGunpowder` | `int` | constant | Weapon upgrade level for gunpowder missile weapons. |
| `weaponMissileMechanical` | `int` | constant | Weapon upgrade level for mechanical missile weapons. |
| `weaponNavalGunpowder` | `int` | constant | Weapon upgrade level for naval gunpowder weapons. |
| `weaponProjectile` | `int` | constant | Projectile upgrade the building grants. |

