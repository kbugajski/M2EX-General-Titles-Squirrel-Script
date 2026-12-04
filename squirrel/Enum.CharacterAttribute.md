# Enum.CharacterAttribute

*Squirrel (house API) · namespace*

Every attribute a character record carries, main and hidden. Several names are block markers that share a value with the first or last member of their block.

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `ambush` | `int` | constant | Bonus to setting up and springing ambushes. |
| `artilleryCommand` | `int` | constant | Command bonus with artillery. |
| `assassination` | `int` | constant | Assassination skill. |
| `attack` | `int` | constant | Attack bonus in battle. |
| `attributeNum` | `int` | constant | One past the last attribute - the count, not an attribute. Our engine appends further slots here for factions past 32 and religions past 10. |
| `authority` | `int` | constant | Authority: the faction leader's hold over his generals. |
| `battleSurgery` | `int` | constant | Chance of wounded men from the character's army surviving the battle. |
| `bodyguardSize` | `int` | constant | Bonus to the size of the character's bodyguard unit. |
| `bodyguardValour` | `int` | constant | Experience bonus for the character's bodyguard unit. |
| `boldness` | `int` | constant | Boldness: how readily a general commits to a fight. |
| `bribery` | `int` | constant | Bonus to bribing enemy forces. |
| `briberyResistance` | `int` | constant | Resistance to being bribed. |
| `cavalryCommand` | `int` | constant | Command bonus with cavalry. |
| `charm` | `int` | constant | Charm: a princess's core skill. |
| `chivalry` | `int` | constant | Chivalry, signed: negative is dread, positive is chivalry. |
| `combatVFaction0` | `int` | constant | Combat bonus against faction 0. |
| `combatVFaction1` | `int` | constant | Combat bonus against faction 1. |
| `combatVFaction10` | `int` | constant | Combat bonus against faction 10. |
| `combatVFaction11` | `int` | constant | Combat bonus against faction 11. |
| `combatVFaction12` | `int` | constant | Combat bonus against faction 12. |
| `combatVFaction13` | `int` | constant | Combat bonus against faction 13. |
| `combatVFaction14` | `int` | constant | Combat bonus against faction 14. |
| `combatVFaction15` | `int` | constant | Combat bonus against faction 15. |
| `combatVFaction16` | `int` | constant | Combat bonus against faction 16. |
| `combatVFaction17` | `int` | constant | Combat bonus against faction 17. |
| `combatVFaction18` | `int` | constant | Combat bonus against faction 18. |
| `combatVFaction19` | `int` | constant | Combat bonus against faction 19. |
| `combatVFaction2` | `int` | constant | Combat bonus against faction 2. |
| `combatVFaction20` | `int` | constant | Combat bonus against faction 20. |
| `combatVFaction21` | `int` | constant | Combat bonus against faction 21. |
| `combatVFaction22` | `int` | constant | Combat bonus against faction 22. |
| `combatVFaction23` | `int` | constant | Combat bonus against faction 23. |
| `combatVFaction24` | `int` | constant | Combat bonus against faction 24. |
| `combatVFaction25` | `int` | constant | Combat bonus against faction 25. |
| `combatVFaction26` | `int` | constant | Combat bonus against faction 26. |
| `combatVFaction27` | `int` | constant | Combat bonus against faction 27. |
| `combatVFaction28` | `int` | constant | Combat bonus against faction 28. |
| `combatVFaction29` | `int` | constant | Combat bonus against faction 29. |
| `combatVFaction3` | `int` | constant | Combat bonus against faction 3. |
| `combatVFaction30` | `int` | constant | Combat bonus against faction 30. |
| `combatVFaction31` | `int` | constant | Combat bonus against faction 31. |
| `combatVFaction4` | `int` | constant | Combat bonus against faction 4. |
| `combatVFaction5` | `int` | constant | Combat bonus against faction 5. |
| `combatVFaction6` | `int` | constant | Combat bonus against faction 6. |
| `combatVFaction7` | `int` | constant | Combat bonus against faction 7. |
| `combatVFaction8` | `int` | constant | Combat bonus against faction 8. |
| `combatVFaction9` | `int` | constant | Combat bonus against faction 9. |
| `combatVReligion0` | `int` | constant | Combat bonus against factions of religion 0. |
| `combatVReligion1` | `int` | constant | Combat bonus against factions of religion 1. |
| `combatVReligion2` | `int` | constant | Combat bonus against factions of religion 2. |
| `combatVReligion3` | `int` | constant | Combat bonus against factions of religion 3. |
| `combatVReligion4` | `int` | constant | Combat bonus against factions of religion 4. |
| `combatVReligion5` | `int` | constant | Combat bonus against factions of religion 5. |
| `combatVReligion6` | `int` | constant | Combat bonus against factions of religion 6. |
| `combatVReligion7` | `int` | constant | Combat bonus against factions of religion 7. |
| `combatVReligion8` | `int` | constant | Combat bonus against factions of religion 8. |
| `combatVReligion9` | `int` | constant | Combat bonus against factions of religion 9. |
| `command` | `int` | constant | Command: the general's battlefield leadership. |
| `construction` | `int` | constant | Discount on construction in the character's settlement. |
| `defence` | `int` | constant | Defence bonus in battle. |
| `disposition` | `int` | constant | Disposition: a witch's temperament. |
| `electability` | `int` | constant | Electability - papal elections. |
| `eligibility` | `int` | constant | Eligibility for promotion within the church. |
| `endFactionCombat` | `int` | constant | Marks the end of the per-faction combat bonus block; equal to combatVFaction31. |
| `endReligionCombat` | `int` | constant | Marks the end of the per-religion combat bonus block; equal to combatVReligion9. |
| `farming` | `int` | constant | Bonus to the region's farming. |
| `fertility` | `int` | constant | Fertility: the chance of children. |
| `finance` | `int` | constant | Finance: a merchant's core skill. |
| `footInTheDoor` | `int` | constant | Bonus to getting a diplomatic proposal heard. |
| `generosity` | `int` | constant | Generosity. |
| `gunpowderCommand` | `int` | constant | Command bonus with gunpowder units. |
| `health` | `int` | constant | Bonus to public health in the character's settlement. |
| `heresyImmunity` | `int` | constant | Immunity to heresy: 0 is none, anything above 0 is full immunity. |
| `hitPoints` | `int` | constant | Extra hit points for the character himself. |
| `infantryCommand` | `int` | constant | Command bonus with infantry. |
| `influence` | `int` | constant | Influence: weight in diplomacy and at home. |
| `law` | `int` | constant | Bonus to law in the character's settlement. |
| `level` | `int` | constant | Character level. Drives which model a priest or similar is shown with. |
| `lineOfSight` | `int` | constant | Bonus to how far the character can see on the campaign map. |
| `localPopularity` | `int` | constant | Public-order bonus in the character's settlement. |
| `looting` | `int` | constant | Bonus to what the character loots from a sacked settlement. |
| `loyalty` | `int` | constant | Loyalty to the faction leader. |
| `magic` | `int` | constant | Magic: a witch's core skill. |
| `management` | `int` | constant | Management: general governing competence. |
| `mining` | `int` | constant | Bonus to the region's mining income. |
| `movementPoints` | `int` | constant | Bonus to campaign-map movement points. |
| `navalCommand` | `int` | constant | Command bonus at sea. |
| `nightBattle` | `int` | constant | Bonus in night battles, and the ability to fight them. |
| `personalSecurity` | `int` | constant | Resistance to being assassinated. |
| `piety` | `int` | constant | Piety: a priest's core skill. |
| `publicSecurity` | `int` | constant | Bonus to catching enemy agents in the character's settlement. |
| `purity` | `int` | constant | Purity: a priest's resistance to corruption. |
| `sabotage` | `int` | constant | Sabotage skill. |
| `siegeAttack` | `int` | constant | Attack bonus when assaulting a settlement. |
| `siegeDefence` | `int` | constant | Defence bonus when defending a settlement. |
| `siegeEngineering` | `int` | constant | Bonus to building siege equipment. |
| `squalor` | `int` | constant | Modifier to squalor in the character's settlement. |
| `startFactionCombat` | `int` | constant | Marks the start of the per-faction combat bonus block; equal to combatVFaction0. |
| `startReligionCombat` | `int` | constant | Marks the start of the per-religion combat bonus block; equal to combatVReligion0. |
| `subterfuge` | `int` | constant | Subterfuge: the spy's and assassin's core skill. |
| `taxCollection` | `int` | constant | Bonus to the settlement's tax income. |
| `trading` | `int` | constant | Bonus to the settlement's trade income. |
| `trainingAgents` | `int` | constant | Discount on recruiting agents in the character's settlement. |
| `trainingAnimalUnits` | `int` | constant | Discount on recruiting animal units in the character's settlement. |
| `trainingUnits` | `int` | constant | Discount on recruiting units in the character's settlement. |
| `troopMorale` | `int` | constant | Morale bonus the general gives his troops. |
| `unorthodoxy` | `int` | constant | Unorthodoxy: how far a priest strays from doctrine. |
| `unrest` | `int` | constant | Modifier to unrest in the character's settlement. |
| `violence` | `int` | constant | Violence: an inquisitor's willingness to burn people. |

