# Scripting API reference

Generated from the engine's binding registrations by `--generate-script-docs`. Do not edit; edit the registration call.

Two surfaces, one accessor layer underneath. The Lua skin reproduces EOP's spelling so existing mods keep working; the Squirrel API is designed in house and is not a rename of it.

Editor stubs sit beside this file: `eop.lua` (LuaLS `---@meta`) and `api.d.nut` (Quirrel declarations).

## Type vocabulary

Signatures use one canonical vocabulary; each surface spells it in its own types.

| Canonical | Lua | Quirrel |
| --- | --- | --- |
| `bool` | `boolean` | `bool` |
| `int` | `integer` | `integer` |
| `float` | `number` | `float` |
| `string` | `string` | `string` |
| `table` | `table` | `table` |
| `array` | `any[]` | `array` |
| `function` | `function` | `function` |
| `any` | `any` | `any` |
| `void` | (no return) | (no return) |
| `Type?` | `Type?` | `Type` or `null` |
| `Type[]` | `Type[]` | `array` of `Type` |

A reference type (`Character`, `Army`, ...) reads as `nil` / `null` once the object behind it is gone. That is a legal state, not an error: check `.valid` before using one you stored.

## Lua (EOP-compatible skin)

| Page | Kind | Summary |
| --- | --- | --- |
| [Globals](lua/_globals.md) | globals |  |
| [BuildingConstruction](lua/BuildingConstruction.md) | type | One entry in a settlement's construction queue, borrowed for the duration of the event that produced it (`eventData.priorBuild`, `eventData.advisedBuild`). Reads nil afterwards - a queue entry has no identity to hold on to, so there is nothing to hand out that would still mean anything next turn. This is the `buildingInQueue` surface. |
| [EDB](lua/EDB.md) | namespace | The buildings database. Everything here edits the LIVE database: an edit applies immediately, to every settlement, and is NOT saved - the engine writes no database tables into a save, so a script that changes the EDB has to re-apply its changes on load from its own state. |
| [ImDrawList](lua/ImDrawList.md) | type | A window's raw drawing buffer. Everything here draws in SCREEN coordinates, immediately, on top of what the window has already submitted. |
| [ImFont](lua/ImFont.md) | type | A loaded font, as returned by ImGuiIO.Fonts:AddFontFromFileTTF(). Opaque: push it with ImGui.PushFont() or store it in io.FontDefault. Owned by the atlas, never by the script. |
| [ImFontAtlas](lua/ImFontAtlas.md) | type | The font atlas behind ImGuiIO.Fonts. Add fonts to it, then push the ImFont it returns with ImGui.PushFont(). |
| [ImGui](lua/ImGui.md) | namespace | Dear ImGui, the immediate-mode UI that scripts build their in-game panels on. Every call here is only legal inside a draw() handler: the widgets are re-submitted from scratch every frame and there is no retained tree to hold on to. A call made outside the frame - from an event handler, say - logs once naming the line it came from, and does nothing. |
| [ImGuiButtonFlags](lua/ImGuiButtonFlags.md) | namespace | Which mouse buttons an InvisibleButton() reacts to. |
| [ImGuiChildFlags](lua/ImGuiChildFlags.md) | namespace | Flags for BeginChild(): borders, auto-resize, frame styling. |
| [ImGuiCol](lua/ImGuiCol.md) | namespace | An entry in the style colour table. Index for PushStyleColor and ImGuiStyle.Colors. |
| [ImGuiColorEditFlags](lua/ImGuiColorEditFlags.md) | namespace | Flags for ColorEdit / ColorPicker / ColorButton: which pickers, which display format, which components. |
| [ImGuiComboFlags](lua/ImGuiComboFlags.md) | namespace | Flags for BeginCombo() and Combo(). |
| [ImGuiCond](lua/ImGuiCond.md) | namespace | When a Set*() call is allowed to take effect: always, once, on first use, or only when the window has no saved state. |
| [ImGuiDir](lua/ImGuiDir.md) | namespace | A cardinal direction. Used by ArrowButton() and by several style fields. |
| [ImGuiFocusedFlags](lua/ImGuiFocusedFlags.md) | namespace | Flags for IsWindowFocused(): which windows count as focused. |
| [ImGuiHoveredFlags](lua/ImGuiHoveredFlags.md) | namespace | Flags for IsWindowHovered() and IsItemHovered(): what blocks a hover and how long the mouse has to sit still. |
| [ImGuiIO](lua/ImGuiIO.md) | type | Dear ImGui's input and configuration block. The engine owns the input half - it feeds imgui from the game's one window proc - so writing MousePos or KeyCtrl is overwritten on the next frame. |
| [ImGuiInputTextFlags](lua/ImGuiInputTextFlags.md) | namespace | Flags for the InputText family: character filters, edit behaviour. |
| [ImGuiKey](lua/ImGuiKey.md) | namespace | A key code, for IsKeyDown / IsKeyPressed / IsKeyReleased. Named keys only - this is not a character code and does not depend on the keyboard layout. |
| [ImGuiMod](lua/ImGuiMod.md) | namespace | Keyboard modifier bits, OR-ed into an ImGuiKey for a chord. |
| [ImGuiMouseButton](lua/ImGuiMouseButton.md) | namespace | Mouse button index. |
| [ImGuiMouseCursor](lua/ImGuiMouseCursor.md) | namespace | A cursor shape, for SetMouseCursor(). |
| [ImGuiPopupFlags](lua/ImGuiPopupFlags.md) | namespace | Flags for OpenPopup and the BeginPopupContext calls: which mouse button, and how an already-open popup is treated. |
| [ImGuiSelectableFlags](lua/ImGuiSelectableFlags.md) | namespace | Flags for Selectable(). |
| [ImGuiSliderFlags](lua/ImGuiSliderFlags.md) | namespace | Flags for the drag and slider families: clamping, logarithmic scale, whether CTRL+click turns the widget into an input box. |
| [ImGuiSortDirection](lua/ImGuiSortDirection.md) | namespace | Ascending / descending, as reported by a table sort spec. |
| [ImGuiStyle](lua/ImGuiStyle.md) | type | The live style block. Writes take effect immediately and are NOT scoped - use PushStyleVar / PushStyleColor for a change that should end with the window. |
| [ImGuiStyleVar](lua/ImGuiStyleVar.md) | namespace | An entry in the style variable table. Index for PushStyleVar. Some are scalars and some are two-component; PushStyleVar routes on the real arity, so passing one number for a two-component var repeats it. |
| [ImGuiTabBarFlags](lua/ImGuiTabBarFlags.md) | namespace | Flags for BeginTabBar(). |
| [ImGuiTabItemFlags](lua/ImGuiTabItemFlags.md) | namespace | Flags for BeginTabItem() and SetTabItemClosed(). |
| [ImGuiTableFlags](lua/ImGuiTableFlags.md) | namespace | Flags for BeginTable(): resizing, reordering, sorting, borders, scrolling, sizing policy and padding. |
| [ImGuiTableSortSpecs](lua/ImGuiTableSortSpecs.md) | type | Sort state of a sortable table, from TableGetSortSpecs(). Valid until EndTable or the next TableGetSortSpecs. |
| [ImGuiTreeNodeFlags](lua/ImGuiTreeNodeFlags.md) | namespace | Flags for TreeNode / TreeNodeEx / CollapsingHeader. |
| [ImGuiWindowFlags](lua/ImGuiWindowFlags.md) | namespace | Flags for Begin() and the child/popup calls built on it. |
| [ImVec2](lua/ImVec2.md) | type | A two-component vector: a position, a size or an alignment. Construct it by calling the type: ImVec2() or ImVec2(x, y). ImVec2.new() takes the same arguments. |
| [ImVec4](lua/ImVec4.md) | type | A four-component vector: a colour with components in 0..1, or a rectangle. Construct it by calling the type: ImVec4() or ImVec4(x, y, z, w). ImVec4.new() takes the same arguments. |
| [M2TW](lua/M2TW.md) | namespace | The root object, with five read-only fields: `M2TW.campaign`, `.battle`, `.stratMap`, `.selectionInfo` and `.uiCardManager`. Each is documented under its own type. Any other name reads nil and warns once. |
| [M2TWEOP](lua/M2TWEOP.md) | namespace | The global grab-bag: mod paths, database access, engine switches, and the texture loader the ImGui.Image call takes its argument from. |
| [M2TWEOP3dObjects](lua/M2TWEOP3dObjects.md) | namespace | Text drawn on the strategy map. ⚠ Do not call any of this from `onPluginLoad` - there is no graphics system yet at that point. |
| [M2TWEOPDU](lua/M2TWEOPDU.md) | namespace | The unit-type registry: look records up, and create new ones. A type created here is a REAL export_descr_unit record appended to the database, not a side entry - export_descr_buildings, descr_strat and the recruitment pools see it with no translation. It keeps the index you give it as its script-facing identity (`eduEntry.index`), which is the number scripts compare against. Create types from `onEduParsed`. That hook fires after the last record is read from export_descr_unit and before anything derived from the table has run, so a new type is finalized by exactly the code that finalizes a file one, and the buildings database - parsed afterwards - resolves recruitment lines against it. Creating one later works, but nothing recruits it until a script adds it somewhere. |
| [M2TWEOPFBX](lua/M2TWEOPFBX.md) | namespace | Load .fbx models at runtime and place them on the map. Load a model with an id of your choosing, then create as many objects from it as you like. ⚠ Nothing here is saved. Re-create your models and objects on load. |
| [M2TWEOPSounds](lua/M2TWEOPSounds.md) | namespace | Script-loaded sound effects. Formats: WAV always, plus OGG/Vorbis and MP3 when the matching Miles ASI decoder is present (both ship with the game). FLAC is NOT supported - there is no FLAC decoder. Sounds play on the game's own channel pool, so they obey the master and SFX volume sliders, go quiet when the window loses focus and stop with everything else; the pool is sixteen 2D channels. |
| [RecruitmentItem](lua/RecruitmentItem.md) | type | One entry on a settlement's recruitment queue, handed to the removeFromUnitQueue hook while it is being removed. Gone afterwards. |
| [aiFaction](lua/aiFaction.md) | type | A faction's campaign AI controller - the container the long-term goal director and the production priorities hang off. Held by faction id, so it stays usable outside `onAiTurn`. |
| [aiFactionData](lua/aiFactionData.md) | type | Per-faction weightings for an alternative campaign AI. Stored and read back; no game system consumes these values yet. The rows exist so a mod's configuration code runs unchanged. |
| [aiFactionValues](lua/aiFactionValues.md) | type | The campaign AI's absolute picture of one faction: population, territory, fleets, armies, free strength. Recomputed at the start of that faction's AI turn and read by every AI component through the turn, so it is at most one turn stale and a write biases exactly one turn. |
| [aiLongTermGoalDirector](lua/aiLongTermGoalDirector.md) | type | A faction's long-term goal director: who it wants to fight, who it wants to ally with, how hard it defends and whether it is planning a landing. Held by faction id, so it stays usable outside `onCalculateLTGD`. |
| [aiObjective](lua/aiObjective.md) | namespace | One concrete objective under the battle AI's plan. Several are live at once, each owning a detachment of units. |
| [aiPersonality](lua/aiPersonality.md) | type | A faction's global production controller: the build and recruit priorities every one of its regions is seeded from, plus the list of per-region controllers. |
| [aiPlan](lua/aiPlan.md) | namespace | The top-level plan the battle AI's group tactical analyser has settled on. |
| [aiProductionController](lua/aiProductionController.md) | type | What the AI intends to build and recruit in ONE region. Created when the faction takes the region and destroyed when it loses it; held as (faction, region) so a stale one reads nil rather than someone else's settlement. |
| [ancillary](lua/ancillary.md) | type | One export_descr_ancillaries.txt record. This is the DATABASE entry, not a per-character copy: every character holding this ancillary shares it, so a write here changes it for all of them. |
| [armyStruct](lua/armyStruct.md) | type | An army or navy - the stack a character leads, an unled garrison force, or a fleet. Held as a generation-counted handle, so a reference to a stack that has since been destroyed reads as dead rather than as freed memory. `siegeStruct`'s members are registered here too: `army.siege` is this same army when it is besieging something and nil otherwise, so `army.siege.siegeTurns` works. |
| [attackStats](lua/attackStats.md) | type | One weapon on a unit type: its attack value, its charge, its ammunition and the flags that decide how the battle resolver treats it. Obtained from an `eduEntry` (`primaryStats`, `secondaryStats`, `mountStats`, ...). A write goes to the record AND to the staged slot the loader routes from, so it survives the recalculation the write itself triggers. |
| [battleAI](lua/battleAI.md) | type | One side's grand tactical AI. `gtaPlan` is the row that matters: it is the only writable member on this type and it is how a script takes the battle over. |
| [battleArmy](lua/battleArmy.md) | type | An army's battle statistics record. Every field is engine bookkeeping that the next casualty or the end of the battle rewrites, so every write is refused. |
| [battleBuildingStats](lua/battleBuildingStats.md) | type | A battle building's descr_walls record. A read-only table carrying the record's own keys AND the level 0 `towerStats` keys, because this name has always served the tower's firing statistics as well as the record. Kept for compatibility with scripts written against older versions. |
| [battleBuildingType](lua/battleBuildingType.md) | namespace | The kind of battlefield building an object is. Sparse on purpose: EOP names only the four values its callers test for, and the engine's enum has more. |
| [battleCameraStruct](lua/battleCameraStruct.md) | type | Where the battle camera is, as a read-only table of three keys. A snapshot from `M2TWEOP.getBattleCamCoords`; nothing writes back. |
| [battleObjective](lua/battleObjective.md) | type | One AI battle objective - a task with units allocated to it. Addressed by the battle-unique id the objective already carries, so it reads nil once the AI drops it. |
| [battlePos](lua/battlePos.md) | type | A battlefield position, as a read-only table with two keys. A snapshot; nothing writes back. |
| [battleResidence](lua/battleResidence.md) | type | The settlement, fort or camp the battle is being fought over. The `battleBuildings` members are registered on this type as well, because the building list lives here - `res.battleBuildings.buildingCount` and `res.buildingCount` are the same call. |
| [battleSide](lua/battleSide.md) | type | One side of the battle - what the engine calls an alliance. Addressed by its index, 0 .. sidesNum-1. |
| [battleSideArmy](lua/battleSideArmy.md) | type | One army's slot on its side: the reinforcement and withdraw flags, and the deployment areas. Identified by the army itself, so it reads nil the moment that army is gone. |
| [battleState](lua/battleState.md) | namespace | Which phase of a battle is running. |
| [battleStrengthStruct](lua/battleStrengthStruct.md) | type | One side's strength as the battle AI tallies it, field for field. Read-only snapshot. |
| [battleStruct](lua/battleStruct.md) | type | The running battle. Reads nil whenever there is no battle constructed - the one thing every battle script has to check first. |
| [battleSuccess](lua/battleSuccess.md) | namespace | How decisive a battle result was. |
| [battleTile](lua/battleTile.md) | type | One 2-metre battlefield tile. The grid is 1000 by 1000 over world coordinates -1000 .. +1000. All three members are read-only. |
| [battleType](lua/battleType.md) | namespace | The kind of engagement a battle is. The engine calls this the conflict type and has four more values past the ones EOP names, for conflicts that are reported to the strategy map but never generate a battle. |
| [battleUnit](lua/battleUnit.md) | type | A unit's battle statistics record. This is the SAME unit as `unit` seen from the battle's side, so a reference to it dies with the unit. Every field is engine bookkeeping and every write is refused. |
| [battlefieldEngines](lua/battlefieldEngines.md) | type | Every siege engine on the battlefield, whether crewed or abandoned. |
| [building](lua/building.md) | type | One constructed building INSIDE a settlement. Not to be confused with `edbEntry`, which is the export_descr_buildings record this building is an instance of. |
| [buildingBattle](lua/buildingBattle.md) | type | A building inside a settlement battle - a wall segment, a tower, a gate, a plaza building. Generation-counted like the campaign references, so one that was destroyed reads dead rather than as freed memory. |
| [buildingCapability](lua/buildingCapability.md) | namespace | The effects a building can grant, as spelled in `export_descr_buildings`. Indexes the engine's CAPABILITY_TYPE table. |
| [buildingInQueue](lua/buildingInQueue.md) | type | A construction item - one type for both the live queue and the options list. `percentBuilt` and `isFrozen` write through; every other key's write is a named functional refusal. |
| [buildingInfoScroll](lua/buildingInfoScroll.md) | type | The building info scroll, while it is open. Reads nil when it is not. Same two-case shape as the unit scroll: `building` for one that stands, `edbEntry` for one the player is only looking at. `settlement` answers in both cases. |
| [buildingLevel](lua/buildingLevel.md) | type | One tier of a building chain - `wooden_wall` inside `hinterland_walls`. This is where the cost, the pictures, the display strings and all the capability lines live; the edbEntry above it holds only what the whole chain shares. |
| [buildingsQueue](lua/buildingsQueue.md) | type | A settlement's construction queue. Read-only: the length is a container length, add or remove an item instead. |
| [campaignDb](lua/campaignDb.md) | type | descr_campaign_db. Only the `display` group is bound so far. |
| [campaignDbDisplay](lua/campaignDbDisplay.md) | type | descr_campaign_db's `display` group. Rome has no campaign database at all: every field reads zero and every write refuses there. |
| [campaignDbExtra](lua/campaignDbExtra.md) | type | 41 of descr_campaign_db's settings, grouped by topic rather than in the file's own order. Every field is a live CampaignDB static: a write takes effect at the next read, and nothing caches any of them. Medieval II only - Rome has no descr_campaign_db and no CampaignDB class, so every field reads a neutral value and refuses the write there. |
| [campaignDifficulty1](lua/campaignDifficulty1.md) | type | The first campaign-difficulty modifier block. ⚠ READ-ONLY: every one of these is derived from the campaign difficulty at the start of every faction's turn, so a stored write would silently revert the moment the next faction acts. Every setter refuses and logs why. |
| [campaignDifficulty2](lua/campaignDifficulty2.md) | type | The second campaign-difficulty modifier block. Read-only for the same reason as `campaignDifficulty1` - see that type. |
| [campaignStruct](lua/campaignStruct.md) | type | The campaign - the singleton the whole strategy game hangs off. There is exactly one and it exists for the whole process, so this reference never goes stale - ask `isLoaded` whether a campaign is actually open. |
| [capability](lua/capability.md) | type | One capability line of a building level - what the line DOES, as opposed to when it applies. The same engine node is also presented as a `recruitPool`; the two tables differ only in which of its fields they name. |
| [cardinal](lua/cardinal.md) | type | One cardinal in the college, or one vote in the last election. Addressed by (which list, index) - the lists are compacted when a cardinal dies, so an index held across that names a different cardinal. It can never dangle. |
| [character](lua/character.md) | type | A character as it exists on the strategy map: a general, an agent, a family member who is on the map right now. Dead characters, wives, children and off-map characters do NOT have one of these - they have a `characterRecord`, which this type reaches through `.characterRecord`. |
| [characterAttr](lua/characterAttr.md) | namespace | Every attribute a character record carries, main and hidden. Several names are block markers that share a value with the first or last member of their block. |
| [characterMovementExtents](lua/characterMovementExtents.md) | type | The pathfinder's answer to "where can this character go". A rectangle of tiles around the character; most of the rectangle is usually NOT reachable, so test each tile rather than assuming. ⚠ Every read re-asks the question. That is cheap while the answer is still cached - the same turn, the character not having moved - and re-runs the flood when it is not, so pull what you need out of one in a single pass and do not keep it across a turn. |
| [characterRecord](lua/characterRecord.md) | type | The persistent half of a character: names, attributes, traits, ancillaries, family, life and death. EVERY named character has one, including dead ones, wives, children and characters who are off the map - which is exactly the set `character` does not cover. |
| [characterType](lua/characterType.md) | namespace | What kind of character an agent or general is. |
| [collegeOfCardinals](lua/collegeOfCardinals.md) | type | The College of Cardinals. Nil until a campaign with a papal faction has opened, and always nil in Rome. |
| [combatStatus](lua/combatStatus.md) | namespace | How a unit is faring in the melee it is currently in. |
| [constructionOptions](lua/constructionOptions.md) | type | What a settlement could start building now. Read-only: the three numbers are totals of a list rebuilt on demand from the building database. |
| [constructionType](lua/constructionType.md) | namespace | What an entry in a settlement's construction queue is doing. |
| [coordPair](lua/coordPair.md) | type | A strategy-map tile coordinate, as a read-only table with two keys. A snapshot; nothing writes back. |
| [crusadeReward](lua/crusadeReward.md) | type | What one faction gets for winning a crusade or jihad. A live view: assigning to `money` or `experience` writes through to the holy war it came from. |
| [crusadeStruct](lua/crusadeStruct.md) | type | The campaign's crusade slot. There is exactly one and it always exists - a crusade that is not running has no target and an outcome of 0. Medieval II only. |
| [deathType](lua/deathType.md) | namespace | How a character left the game. Also covers removals that are not deaths. |
| [decisionValuesLTGD](lua/decisionValuesLTGD.md) | type | One faction's whole AI stance towards one other faction: the defensive and invasion postures, their priorities, the diplomacy wants and the point totals behind them. Held as (owner, target) faction ids, so it stays usable for the campaign; writing during `onCalculateLTGD` is the intended way to steer the campaign AI. |
| [defendType](lua/defendType.md) | namespace | How the campaign AI intends to defend against one particular enemy faction. |
| [defenseStats](lua/defenseStats.md) | type | One defence block on a unit type: armour, parry skill and shield. Obtained from an `eduEntry` (`primaryDefenseStats`, `mountDefenseStats`, ...). |
| [deploymentAreaS](lua/deploymentAreaS.md) | type | A polygon a side's units may be placed in. Every member is engine-built: the outline, the bounding box and the width and height are all derived from the point list when the area is closed. |
| [dipRelType](lua/dipRelType.md) | namespace | Diplomatic relation kinds, as `campaign:checkDipStance` and `campaign:setDipStance` take them. These are relation FLAGS, not the 0-600 attitude scale the engine calls DIPLOMATIC_STANCE. |
| [edbEntry](lua/edbEntry.md) | type | One building CHAIN from export_descr_buildings.txt - `market`, `hinterland_roads`. Holds what the whole chain shares (its classification, its flags, its name) plus the list of levels. Addressed by its record index, which is stable for the process and across save/load on the same data files. |
| [eduEntry](lua/eduEntry.md) | type | One record in export_descr_unit: the TYPE a unit is, not a unit. Everything here is live and shared - a write changes the type for every unit of it, everywhere, immediately. ⚠ The engine does not save a change; re-apply it from your own state after a load. |
| [engineRecord](lua/engineRecord.md) | type | One row of descr_engines: a ram, a ladder, a siege tower, a catapult. Shared by every engine of that kind on the field and by the AI's planning, so it is read-only throughout. Unlike everything else the battle serves, a record outlives the battle: it is what the engine files said, so a reference kept from one battle still reads in the next. |
| [engineType](lua/engineType.md) | namespace | The class of a siege engine or siege machine. Values 16 and 21 upward are not named here: 16 is the engine's artillery/machine boundary marker. |
| [eop3dText](lua/eop3dText.md) | type | A line of text pinned to a position on the strategy map. Create it with `M2TWEOP3dObjects.make3dText`, place it with `setCoords`, size it with `scale`, then `startDrawing`. Coordinates are map tiles for x and y and a height above the ground for z. Reads nil after `delete`. |
| [eop3dTextFont](lua/eop3dTextFont.md) | type | A font request made with `M2TWEOP3dObjects.makeTextFont`. Opaque; pass it to `make3dText`. ⚠ The name, weight and italic flag are recorded and then ignored - arbitrary system fonts are not rasterised at runtime, so all map text draws in the built-in font. |
| [eopAiConfig](lua/eopAiConfig.md) | type | The global knobs for an alternative campaign AI, reached through `M2TWEOP.getEopAiConfig()`. Stored and read back; no game system consumes these values yet - the game runs its own campaign AI. The first write logs one line saying so. |
| [eopRebelFaction](lua/eopRebelFaction.md) | type | A rebel faction's LOOK: banner colour, banner symbol and the character models its generals use. Held index-parallel to the rebel record and read at the banner draw itself. Get one with `M2TWEOP.getRebelFaction(name)`. |
| [eopSound](lua/eopSound.md) | type | A sound a script loaded with `M2TWEOPSounds.createEOPSound`. Opaque: pass it back to the other `M2TWEOPSounds` functions. Reads nil once it has been deleted, and ids are never reused, so a stale one can never turn into somebody else's sound. |
| [factionDiplomacy](lua/factionDiplomacy.md) | type | What one faction thinks of another. DIRECTED: the engine keeps (a,b) and (b,a) separately, so read both for the symmetric picture. Addressed by the faction pair, not by a pointer into the matrix - the matrix is resized when the faction count changes. |
| [factionRecord](lua/factionRecord.md) | type | A faction's descr_sm_factions record. Addressed by faction id and alive for the whole process, including for factions that are not in the campaign. Everything on it is database state, not campaign state: it is NOT saved, and every edit has to be re-applied after a load. |
| [factionStruct](lua/factionStruct.md) | type | A faction. Addressed by its stable faction id rather than by a slot handle, so the reference stays usable for the whole campaign - including after the faction is destroyed, which is a state you can ask about through `deadStatus`. |
| [fbxModel](lua/fbxModel.md) | type | An .fbx file loaded by `M2TWEOPFBX.addFbxModel`. Place instances of it on the map with `M2TWEOPFBX.addFbxObject`. |
| [fbxObject](lua/fbxObject.md) | type | One placed instance of an `fbxModel`: a position, a size, and three flags. Everything about it is also reachable through the `M2TWEOPFBX.*` functions. |
| [formationType](lua/formationType.md) | namespace | The formation a unit is in. WARNING: values from 5 up differ in Rome, which has a testudo the Medieval engine dropped - see idocs/part3/ENUMS.md. |
| [fortBattleInfo](lua/fortBattleInfo.md) | type | The fort in a battle. Read-only snapshot with six keys; the three object keys are live references. |
| [fortStruct](lua/fortStruct.md) | type | A fort on the strategy map. Addressed by the tile it stands on, because forts have no stable index - the manager compacts its array when one is removed. |
| [gameDataAll](lua/gameDataAll.md) | namespace | The older root object. `gameDataAll.get()` returns this same table; `.campaignStruct`, `.battleStruct`, `.stratMap`, `.uiCardManager` and `.selectionInfo` are the objects `M2TW.campaign`, `M2TW.battle`, `M2TW.stratMap`, `M2TW.uiCardManager` and `M2TW.selectionInfo` - the same objects, not copies. Kept for compatibility with scripts written against older versions. |
| [gameSTDUI](lua/gameSTDUI.md) | namespace | A handle onto the game's own UI element tree. One function: find an OPEN element by the name the layout gives it, then walk down with `uiElementStruct:getSubElement`. |
| [guild](lua/guild.md) | type | One guild from descr_guilds.txt: which building it needs and what its three level thresholds are. Medieval II only - Rome has no guild system, so every guild accessor there reads empty. |
| [holdRegionsWinCondition](lua/holdRegionsWinCondition.md) | type | A faction's victory condition. Read-only - it is what descr_win_conditions.txt said, plus the text the campaign shows for it. Held by faction rather than by its own identity, so the reference keeps working across a save and across the campaign replacing the condition. |
| [interFactionLTGD](lua/interFactionLTGD.md) | type | The campaign AI's picture of one faction's position relative to another: shared border, frontline strength and the two 'is this my strongest / weakest neighbour' flags. Not symmetric - (a, b) and (b, a) are different rows. Refilled at the end of each faction's turn. |
| [invadeType](lua/invadeType.md) | namespace | How the campaign AI intends to go after one particular enemy faction. |
| [jihadStruct](lua/jihadStruct.md) | type | The campaign's jihad slot. Same shape as `crusadeStruct` and the same one-per- campaign rule. Medieval II only. |
| [landMass](lua/landMass.md) | type | A collection of regions reachable from each other by land: a continent or an island. |
| [landingPoint](lua/landingPoint.md) | type | One place a fleet can put an army ashore in a region. Read-only snapshot; the two tiles are live references. |
| [landingTile](lua/landingTile.md) | type | A landing tile on a sea-connected frontier. Read-only snapshot. |
| [lineData](lua/lineData.md) | type | A defensive line. Read-only snapshot with seven keys; the midpoint is derived from the two ends. |
| [managePolicy](lua/managePolicy.md) | namespace | The management policy the campaign AI applies to a settlement it controls. |
| [mapImageStruct](lua/mapImageStruct.md) | type | A strategy-map overlay: one colour per map TILE, painted by region or by tile, then turned into a texture ImGui.Image can draw. Create one with `mapImageStruct.makeMapImage()`. The colours are not pixels - the image is the size of the tile grid, and `loadMapTexture` is what scales it up over a background picture. |
| [mercPool](lua/mercPool.md) | type | A mercenary pool from descr_mercenaries.txt. Addressed by its index, which the engine itself already treats as network-safe. |
| [mercPoolUnit](lua/mercPoolUnit.md) | type | One hireable entry in a mercenary pool. Addressed by (pool, entry) - the engine's own network-safe mercenary index. |
| [minorSettlementBalance](lua/minorSettlementBalance.md) | type | Income and growth modifiers for minor settlements. There is one settlement per region, so there is nothing for them to apply to: the fields read fixed defaults and nothing writes back. |
| [moraleStatus](lua/moraleStatus.md) | namespace | A unit's morale band, in descending order of steadiness. |
| [mountClass](lua/mountClass.md) | namespace | The broad class of a unit's mount. WARNING: value 3 is EOP's `infantry`, but the engine's mount class 3 is the chariot - see idocs/part3/ENUMS.md. |
| [mountStruct](lua/mountStruct.md) | type | One record of descr_mount.txt - the physical description of a horse, camel, elephant, chariot or scorpion cart. Addressed by its record index, which is stable for the process: the database is filled once at startup and never compacted. Reached from `eduEntry.mount`, or by name through `M2TWEOP.getMount`. |
| [movementExtentTile](lua/movementExtentTile.md) | type | What a movement flood found at one tile. Read-only snapshot. |
| [neighbourRegion](lua/neighbourRegion.md) | type | A land frontier between two regions. Addressed by (owning region, slot), so it stays valid until the frontier tables are rebuilt. |
| [options1](lua/options1.md) | type | The first settings block. Every field is one of the game's preferences, so a write runs the game's own clamping and derivation rather than poking the struct. A field the game has no preference for refuses the write and logs which one is missing. |
| [options2](lua/options2.md) | type | The second settings block: resolution, audio, difficulty, camera and the hotseat switches. Same rules as options1. |
| [perimeterBuildings](lua/perimeterBuildings.md) | type | One wall ring of a residence. A read-only table: `buildingCount`, a ONE-BASED array of its buildings, and `getBuilding(i)`. Built once per call from the ring as it stands. Medieval II only. |
| [physicalGroundType](lua/physicalGroundType.md) | namespace | The battle-map ground material under a point; drives footing, movement cost and footstep sounds. |
| [plazaData](lua/plazaData.md) | type | The capture point at the centre of a settlement - what the engine calls a battle location. |
| [portStruct](lua/portStruct.md) | type | A port's land section. Addressed by its tile; the dock is a separate object on a separate tile, reachable through `dock`. |
| [productionBias](lua/productionBias.md) | namespace | A hint the campaign AI's global production controller pushes onto a settlement, biasing what it builds and recruits. |
| [projectileStruct](lua/projectileStruct.md) | type | The projectile an attack slot fires - one record from descr_projectile. Reached through an `attackStats`, never on its own, and shared by every unit whose weapon names it: writing a field here changes it for all of them. |
| [rainLevel](lua/rainLevel.md) | namespace | How hard it is coming down. |
| [rainType](lua/rainType.md) | namespace | What is falling out of the sky. |
| [rebelCategory](lua/rebelCategory.md) | type | One unit-category bucket of a rebel faction - the infantry, cavalry, siege (and so on) unit types a revolt of this faction may raise. Addressed as (record, category), so it stays valid across save/load and reads nil if the record stops existing. |
| [rebelFaction](lua/rebelFaction.md) | type | One `descr_rebel_factions.txt` entry: a named band of rebels, its category, its spawn weight and its six buckets of unit types. Addressed by its record index, which is stable for the process and across save/load on the same data files, so it is safe in `persistent`. |
| [rebelUnit](lua/rebelUnit.md) | type | One unit type a rebel faction can raise, with the armour, weapon and size overrides its descr_rebel_factions line carries. Addressed as (record, category, slot). |
| [recruitPool](lua/recruitPool.md) | type | A recruitment line of a building level. The same engine node as `capability`, with the pooling fields named. Note that the engine's list this comes from holds EVERY non-value capability, not only pools - agents, agent limits, ancillaries and unit limits are in here too, which is why the getters below check the type. |
| [recruitmentCapability](lua/recruitmentCapability.md) | type | One pooled-unit recruitment capability - the recruit_pool line. A read-only snapshot; the EDB record behind it is writable through `edbEntry`. Medieval II only. |
| [recruitmentOptions](lua/recruitmentOptions.md) | type | What a settlement could recruit now. Read-only: the three numbers are totals of a list rebuilt on demand from the unit database. |
| [regionStruct](lua/regionStruct.md) | type | A region of the campaign map. Addressed by id; regions are created with the map and never destroyed, so the reference is good for the whole campaign. |
| [resourceType](lua/resourceType.md) | namespace | Trade resources, in vanilla Medieval II's `descr_sm_resources` order. A mod that reorders or extends that file changes what these indices mean - read the resource's name if you need to be sure. |
| [roadStruct](lua/roadStruct.md) | type | A road on the strategy map - either a region's internal road or one crossing a frontier. Addressed by its slot in the road manager, which only ever grows. |
| [scripting](lua/scripting.md) | namespace | Information about the engine and the scripting API itself. Available in every phase, before any game exists. |
| [seaConnectedRegion](lua/seaConnectedRegion.md) | type | A sea frontier: a region this one can reach by ship, with the trade it carries. |
| [searchType](lua/searchType.md) | namespace | Which strategy-map pathfinding search to run - what the search is allowed to walk through and what it is looking for. |
| [selectionInfo](lua/selectionInfo.md) | type | What the player currently has selected, split in two: the `selected*` rows answer for the player's own objects and the `selectedEnemy*` rows for everybody else's. All nine are read-only; assign through `uiCardManager` if you want to change the selection. |
| [settlementCapability](lua/settlementCapability.md) | type | One capability level. A read-only snapshot: the level is rebuilt from the buildings and the faction every time it is read. |
| [settlementInfoScroll](lua/settlementInfoScroll.md) | type | The settlement info scroll, while it is open. Reads nil when it is not. |
| [settlementRecruitmentPool](lua/settlementRecruitmentPool.md) | type | One banked recruitment pool entry. `availablePool` writes through; `eduIndex` is the key and is refused. |
| [settlementStats](lua/settlementStats.md) | type | A settlement's growth, order and money breakdown - 51 numbers. A SNAPSHOT the engine recomputes every turn: every write is refused with a diagnostic naming the key, except `population` on `settlementStruct.settlementStats` (not on `settlementStatsLastTurn`, which is history). `pairs()` over it yields nothing - it is a proxy - so index it by name. |
| [settlementStruct](lua/settlementStruct.md) | type | A settlement - a city, a town or a castle. Held as a generation-counted handle, so a reference to a settlement that has since been razed reads as nil rather than as freed memory. |
| [siegeEngineStruct](lua/siegeEngineStruct.md) | type | One siege engine: a ram, a ladder, a tower, an artillery piece. Addressed by the battle-unique id the engine already carries, which is also what the network uses, so it survives the engine list being compacted. |
| [sortType](lua/sortType.md) | namespace | Sort keys for `army:sortStack`. Plugin-defined ordering, not an engine enum; 0 is reserved as "no further key" so the first key can never be 0. |
| [stratMap](lua/stratMap.md) | type | The strategy map. A process-lifetime singleton, reached as `M2TW.stratMap`; it is valid between campaigns too, and `isLoaded` is how you ask whether a map is open. |
| [stratMovePath](lua/stratMovePath.md) | type | One route between two tiles. Read-only snapshot of the answer the pathfinder gave; it does not follow the map afterwards. Also a one-based array of its `coordPair`s. |
| [strategyGroundType](lua/strategyGroundType.md) | namespace | The campaign-map terrain type of a tile; drives movement cost, farming and what can be built. |
| [stratmap](lua/stratmap.md) | namespace | The legacy campaign-map table, from the generation before everything moved onto `M2TWEOP`. Kept for compatibility with scripts written against older versions, which still use it. A container: the functions are on `stratmap.objects`, `.camera` and `.game`. |
| [stratmap.camera](lua/stratmap.camera.md) | namespace | The campaign-map camera. |
| [stratmap.game](lua/stratmap.game.md) | namespace | The legacy campaign table. Every row is an alias for something on `M2TWEOP` or on `factionStruct`; kept for compatibility with scripts written against older versions, which call these names and nothing else. |
| [stratmap.objects](lua/stratmap.objects.md) | namespace | Extra models and custom battle maps on the campaign map. `stratMap` carries the same rows under the same names. |
| [streetPosition](lua/streetPosition.md) | type | A street deployment slot inside a settlement. Read-only snapshot. Medieval II only. |
| [terrainFeatureHill](lua/terrainFeatureHill.md) | type | A hill the AI considers worth defending. |
| [terrainFeatures](lua/terrainFeatures.md) | type | The AI's read of the battlefield: the hills worth defending and the ridge lines that bound them, plus the playable area's dimensions. |
| [terrainLine](lua/terrainLine.md) | type | One segment of a ridge line. Built once when the battle map opens and never moved, so every member is read-only. |
| [tileStruct](lua/tileStruct.md) | type | One tile of the strategy map. Addressed by its coordinates, which never go stale - `valid` on a tile means "this coordinate is on the current map". |
| [tileVisibility](lua/tileVisibility.md) | namespace | What a faction can currently see of one strategy-map tile. |
| [towerStats](lua/towerStats.md) | type | One firing level of a tower or gatehouse. Read-only snapshot. Medieval II only; every key reads 0 in Rome. |
| [tradeResource](lua/tradeResource.md) | type | A trade resource standing on the map. Addressed by its tile. |
| [traitContainer](lua/traitContainer.md) | type | One trait held by one character - a node of that character's trait list. The `traitStruct` members (`traitEntry`, `levelEntry`, `traitPoints`) are registered on this same type and `traitInfo` returns the node itself, so both access paths work. |
| [traitEntry](lua/traitEntry.md) | type | One export_descr_character_traits.txt trait definition, shared by every character who has the trait. |
| [traitLevel](lua/traitLevel.md) | type | One level of one trait definition: its threshold, its localised strings and its attribute effects. |
| [uiCardManager](lua/uiCardManager.md) | type | The card manager: what the player currently has selected, and the unit cards along the bottom of the screen. One per game; reach it through `M2TW.uiCardManager`. |
| [uiElementStruct](lua/uiElementStruct.md) | type | A node in the game's own (non-ImGui) UI tree: a scroll, a frame, a button, a string. Addressed by name path rather than by pointer - see `gameSTDUI.getUiElement`. Every member reads nil / does nothing once the element it names is closed. |
| [uiFamilyLeaf](lua/uiFamilyLeaf.md) | type | One person as the family scroll draws them: their record, which generation they are in, and who sits next to and under them. A leaf is addressed by the character it shows, so a leaf you kept keeps meaning that person - it reads nil once the scroll is shut, once a different house is selected, or once the scroll stops drawing them. |
| [uiFamilyTree](lua/uiFamilyTree.md) | type | The family tree the family scroll draws for one house. Reachable whether or not the scroll is open, so it is safe to fetch once and keep - `familyRoot` is what says which. Everything on it is the DISPLAY structure: who the scroll decided to draw and where. The people themselves are `characterRecord`s, reachable from every leaf. |
| [unit](lua/unit.md) | type | One unit inside an army. Held as a generation-counted handle, so a reference to a unit that has since been destroyed reads as dead rather than as freed memory. `unitPositionData` and `unitStats` are folded onto this type: `unit.unitPositionData` and `unit.unitStats` both hand back the unit, and their members are registered here, so `unit.unitStats.chargeBonus` works. |
| [unitAction](lua/unitAction.md) | namespace | The order a unit is currently executing. WARNING: every value from 10 up is shifted by one against our engine, which has an extra attack-move order - see idocs/part3/ENUMS.md. |
| [unitAiGroupData](lua/unitAiGroupData.md) | type | The battle AI's working notes on one unit. Lives only while the unit is under AI control and is rewritten every AI tick, so read it, do not keep it. Read-only. Two of these look like switches and are not: `inMelee` and `isAvailable` are each one half of a pair the engine keeps in step with a list, and setting the flag alone leaves the AI handing the same unit to two objectives. Give the unit an order instead. |
| [unitBattleProperties](lua/unitBattleProperties.md) | namespace | Toggleable per-unit battle behaviour. A BIT MASK, not a sequence: combine with arithmetic addition or a bitwise or, and test with a bitwise and. |
| [unitCategory](lua/unitCategory.md) | namespace | A unit's broad category, as spelled in export_descr_unit. |
| [unitCategoryClass](lua/unitCategoryClass.md) | namespace | Category and class collapsed into one classification, which is how the AI reasons about a stack's composition. |
| [unitClass](lua/unitClass.md) | namespace | A unit's tactical class, orthogonal to its category. |
| [unitDiscipline](lua/unitDiscipline.md) | namespace | How a unit reacts to orders and to friends breaking around it. |
| [unitGroup](lua/unitGroup.md) | type | A battle unit group. Groups are pre-allocated slots on an army, so a reference is (army, slot, the slot's reuse counter) and goes stale when the army dies OR when the slot is handed to a different group. ⚠ A reference held across an `undefine` and a later `defineUnitGroup` therefore reads nil rather than silently naming the new group. |
| [unitInQueue](lua/unitInQueue.md) | type | A recruitment item - one type for both the live queue and the options list. `experience`, `armourUpg`, `weaponUpg` and `isFrozen` write through; every other key's write is a named functional refusal. |
| [unitInfoScroll](lua/unitInfoScroll.md) | type | The unit info scroll, while it is open. Reads nil when it is not. It shows one of two things and the two rows below say which: a unit that exists, or the TYPE of one nobody has recruited yet - a queue entry, a mercenary on offer, a browser preview. Exactly one of `unit` and `eduEntry` answers. |
| [unitStatus](lua/unitStatus.md) | namespace | What a unit is visibly doing right now. |
| [unitTraining](lua/unitTraining.md) | namespace | How well drilled a unit is; affects how tidily it holds and changes formation. |
| [watchtowerStruct](lua/watchtowerStruct.md) | type | A watchtower. Addressed by its tile, because the manager compacts its array when one is removed. |
| [weaponTechType](lua/weaponTechType.md) | namespace | The technology family a weapon belongs to; picks which building upgrade applies to it. |
| [weaponType](lua/weaponType.md) | namespace | How a weapon is used. Ordering is load-bearing in the engine; do not reorder it. |
| [weatherData](lua/weatherData.md) | type | The live weather block: the fog range, the wind strength and the current precipitation. One per process, so this reference never goes stale. |

## Squirrel (house API)

| Page | Kind | Summary |
| --- | --- | --- |
| [Ancillary](squirrel/Ancillary.md) | type | One export_descr_ancillaries.txt record. This is the database entry, not a per-character copy: every holder shares it, so a write here changes it for all of them. |
| [Army](squirrel/Army.md) | type | An army, navy or garrison stack. Held as a generation-counted handle, so a reference to a stack that has been destroyed reads as null. |
| [Battle](squirrel/Battle.md) | type | The running battle. Reads null whenever there is no battle - which is the first thing any battle script has to check. |
| [BattleAi](squirrel/BattleAi.md) | type | One side's grand tactical AI. `plan` is the only writable member and it is how a script takes the battle over. |
| [BattleArmy](squirrel/BattleArmy.md) | type | An army's battle statistics record. Entirely engine bookkeeping, so entirely read-only. |
| [BattleObjective](squirrel/BattleObjective.md) | type | One AI battle objective - a task with units allocated to it. Reads null once the AI drops it. |
| [BattleResidence](squirrel/BattleResidence.md) | type | The settlement, fort or camp the battle is being fought over, and the list of its battle buildings. |
| [BattleSide](squirrel/BattleSide.md) | type | One side of the battle - what the engine calls an alliance. Addressed by its index, 0 .. sideCount-1. |
| [BattleSideArmy](squirrel/BattleSideArmy.md) | type | One army's slot on its side. Identified by the army, so it reads null the moment that army is gone. |
| [BattleTile](squirrel/BattleTile.md) | type | One 2-metre battlefield tile. The grid is 1000 by 1000 over world coordinates -1000 .. +1000. |
| [BattleUnit](squirrel/BattleUnit.md) | type | A unit's battle statistics record - the SAME unit as `Unit`, seen from the battle's side, so it dies with the unit. Entirely read-only. |
| [BattlefieldEngines](squirrel/BattlefieldEngines.md) | type | Every siege engine on the battlefield, crewed or abandoned. |
| [Building](squirrel/Building.md) | type | One constructed building inside a settlement. Not the export_descr_buildings record - that is BuildingType. |
| [BuildingBattle](squirrel/BuildingBattle.md) | type | A building inside a settlement battle - a wall segment, a tower, a gate, a plaza building. Generation-counted, so one that was destroyed reads dead rather than as freed memory. |
| [BuildingCapability](squirrel/BuildingCapability.md) | type | One capability line of a building level. Addressed as (chain, level, list, position) - the position does NOT shift when a line is removed, because removal disables the line in place. |
| [BuildingConstruction](squirrel/BuildingConstruction.md) | type | One entry in a settlement's construction queue, borrowed for the duration of the event that produced it (`payload.priorBuild`, `payload.advisedBuild`). Reads null afterwards - a queue entry has no identity to hold on to, so there is nothing to hand out that would still mean anything next turn. |
| [BuildingInfoScroll](squirrel/BuildingInfoScroll.md) | type | The building info scroll, while it is open. Reads null when it is not. |
| [BuildingLevel](squirrel/BuildingLevel.md) | type | One tier of a building chain. Addressed as (chain, level); it stays valid across save/load and reads null if the chain stops existing. |
| [BuildingRecruitPool](squirrel/BuildingRecruitPool.md) | type | A recruitment line of a building level. The same engine node as a BuildingCapability, presented with the pooling fields named. |
| [BuildingType](squirrel/BuildingType.md) | type | One building chain from the buildings database - `market`, `hinterland_roads`. Addressed by its record index, which is stable for the process and across save/load on the same data files, so it is safe in `persistent`. |
| [Campaign](squirrel/Campaign.md) | type | The campaign - the singleton the whole strategy game hangs off. There is exactly one and it exists for the whole process, so this reference never goes stale; `isOpen` is the honest "is a campaign running" test. |
| [Cardinal](squirrel/Cardinal.md) | type | One cardinal in the college, or one vote in the last election. Addressed by (which list, index); the lists compact when a cardinal dies, so an index held across that names a different cardinal - it can never dangle. |
| [Character](squirrel/Character.md) | type | A character standing on the campaign map. Dead characters, wives, children and off-map characters have only a CharacterRecord, which this reaches through `record`. |
| [CharacterRecord](squirrel/CharacterRecord.md) | type | The persistent half of a character: names, attributes, traits, ancillaries, family, life and death. Every named character has one, including dead ones, wives, children and characters who are off the map. |
| [CollegeOfCardinals](squirrel/CollegeOfCardinals.md) | type | The College of Cardinals. Medieval II only. |
| [Crusade](squirrel/Crusade.md) | type | The campaign's crusade slot. There is exactly one and it always exists - a crusade that is not running has no target and an outcome of 0. |
| [DeploymentArea](squirrel/DeploymentArea.md) | type | A polygon a side's units may be placed in. Entirely engine-built, so entirely read-only. |
| [EngineRecord](squirrel/EngineRecord.md) | type | One row of descr_engines: a ram, a ladder, a siege tower, a catapult. Shared by every engine of that kind on the field and by the AI's planning, so it is read-only throughout. |
| [Enum](squirrel/Enum.md) | namespace | Every named constant the engine exposes, one table per enum. Values are integers; compare against them rather than against literals, because a mod that reorders the underlying data can move them. |
| [Enum.BattleAiObjective](squirrel/Enum.BattleAiObjective.md) | namespace | One concrete objective under the battle AI's plan. Several are live at once, each owning a detachment of units. |
| [Enum.BattleAiPlan](squirrel/Enum.BattleAiPlan.md) | namespace | The top-level plan the battle AI's group tactical analyser has settled on. |
| [Enum.BattleBuildingType](squirrel/Enum.BattleBuildingType.md) | namespace | The kind of battlefield building an object is. Sparse on purpose: EOP names only the four values its callers test for, and the engine's enum has more. |
| [Enum.BattleState](squirrel/Enum.BattleState.md) | namespace | Which phase of a battle is running. |
| [Enum.BattleSuccess](squirrel/Enum.BattleSuccess.md) | namespace | How decisive a battle result was. |
| [Enum.BattleType](squirrel/Enum.BattleType.md) | namespace | The kind of engagement a battle is. The engine calls this the conflict type and has four more values past the ones EOP names, for conflicts that are reported to the strategy map but never generate a battle. |
| [Enum.BuildingCapability](squirrel/Enum.BuildingCapability.md) | namespace | The effects a building can grant, as spelled in `export_descr_buildings`. Indexes the engine's CAPABILITY_TYPE table. |
| [Enum.CharacterAttribute](squirrel/Enum.CharacterAttribute.md) | namespace | Every attribute a character record carries, main and hidden. Several names are block markers that share a value with the first or last member of their block. |
| [Enum.CharacterType](squirrel/Enum.CharacterType.md) | namespace | What kind of character an agent or general is. |
| [Enum.CombatStatus](squirrel/Enum.CombatStatus.md) | namespace | How a unit is faring in the melee it is currently in. |
| [Enum.ConstructionType](squirrel/Enum.ConstructionType.md) | namespace | What an entry in a settlement's construction queue is doing. |
| [Enum.DeathType](squirrel/Enum.DeathType.md) | namespace | How a character left the game. Also covers removals that are not deaths. |
| [Enum.DefendPolicy](squirrel/Enum.DefendPolicy.md) | namespace | How the campaign AI intends to defend against one particular enemy faction. |
| [Enum.DiplomaticRelation](squirrel/Enum.DiplomaticRelation.md) | namespace | Diplomatic relation kinds, as `campaign:checkDipStance` and `campaign:setDipStance` take them. These are relation FLAGS, not the 0-600 attitude scale the engine calls DIPLOMATIC_STANCE. |
| [Enum.DisasterType](squirrel/Enum.DisasterType.md) | namespace | The values behind `eventTrigger.disasterType`. The EOP skin turns these into strings; the Squirrel payload keeps the integer, so this is how a Squirrel handler names one. |
| [Enum.FormationType](squirrel/Enum.FormationType.md) | namespace | The formation a unit is in. WARNING: values from 5 up differ in Rome, which has a testudo the Medieval engine dropped - see idocs/part3/ENUMS.md. |
| [Enum.InvadePolicy](squirrel/Enum.InvadePolicy.md) | namespace | How the campaign AI intends to go after one particular enemy faction. |
| [Enum.ManagePolicy](squirrel/Enum.ManagePolicy.md) | namespace | The management policy the campaign AI applies to a settlement it controls. |
| [Enum.MissionSuccessLevel](squirrel/Enum.MissionSuccessLevel.md) | namespace | The values behind `eventTrigger.missionSuccessLevel`. The EOP skin turns these into strings; the Squirrel payload keeps the integer, so this is how a Squirrel handler names one. |
| [Enum.MountClass](squirrel/Enum.MountClass.md) | namespace | The broad class of a unit's mount. WARNING: value 3 is EOP's `infantry`, but the engine's mount class 3 is the chariot - see idocs/part3/ENUMS.md. |
| [Enum.PathSearchType](squirrel/Enum.PathSearchType.md) | namespace | Which strategy-map pathfinding search to run - what the search is allowed to walk through and what it is looking for. |
| [Enum.PhysicalGroundType](squirrel/Enum.PhysicalGroundType.md) | namespace | The battle-map ground material under a point; drives footing, movement cost and footstep sounds. |
| [Enum.PrecipitationLevel](squirrel/Enum.PrecipitationLevel.md) | namespace | How hard it is coming down. |
| [Enum.PrecipitationType](squirrel/Enum.PrecipitationType.md) | namespace | What is falling out of the sky. |
| [Enum.ProductionBias](squirrel/Enum.ProductionBias.md) | namespace | A hint the campaign AI's global production controller pushes onto a settlement, biasing what it builds and recruits. |
| [Enum.RansomType](squirrel/Enum.RansomType.md) | namespace | The values behind `eventTrigger.ransomType`. The EOP skin turns these into strings; the Squirrel payload keeps the integer, so this is how a Squirrel handler names one. |
| [Enum.ResourceType](squirrel/Enum.ResourceType.md) | namespace | Trade resources, in vanilla Medieval II's `descr_sm_resources` order. A mod that reorders or extends that file changes what these indices mean - read the resource's name if you need to be sure. |
| [Enum.SiegeEngineClass](squirrel/Enum.SiegeEngineClass.md) | namespace | The class of a siege engine or siege machine. Values 16 and 21 upward are not named here: 16 is the engine's artillery/machine boundary marker. |
| [Enum.StackSortKey](squirrel/Enum.StackSortKey.md) | namespace | Sort keys for `army:sortStack`. Plugin-defined ordering, not an engine enum; 0 is reserved as "no further key" so the first key can never be 0. |
| [Enum.StrategyGroundType](squirrel/Enum.StrategyGroundType.md) | namespace | The campaign-map terrain type of a tile; drives movement cost, farming and what can be built. |
| [Enum.TileVisibility](squirrel/Enum.TileVisibility.md) | namespace | What a faction can currently see of one strategy-map tile. |
| [Enum.UnitActionStatus](squirrel/Enum.UnitActionStatus.md) | namespace | What a unit is visibly doing right now. |
| [Enum.UnitBattleProperty](squirrel/Enum.UnitBattleProperty.md) | namespace | Toggleable per-unit battle behaviour. A BIT MASK, not a sequence: combine with arithmetic addition or a bitwise or, and test with a bitwise and. |
| [Enum.UnitCategory](squirrel/Enum.UnitCategory.md) | namespace | A unit's broad category, as spelled in export_descr_unit. |
| [Enum.UnitCategoryClass](squirrel/Enum.UnitCategoryClass.md) | namespace | Category and class collapsed into one classification, which is how the AI reasons about a stack's composition. |
| [Enum.UnitClass](squirrel/Enum.UnitClass.md) | namespace | A unit's tactical class, orthogonal to its category. |
| [Enum.UnitDiscipline](squirrel/Enum.UnitDiscipline.md) | namespace | How a unit reacts to orders and to friends breaking around it. |
| [Enum.UnitMorale](squirrel/Enum.UnitMorale.md) | namespace | A unit's morale band, in descending order of steadiness. |
| [Enum.UnitOrder](squirrel/Enum.UnitOrder.md) | namespace | The order a unit is currently executing. WARNING: every value from 10 up is shifted by one against our engine, which has an extra attack-move order - see idocs/part3/ENUMS.md. |
| [Enum.UnitTraining](squirrel/Enum.UnitTraining.md) | namespace | How well drilled a unit is; affects how tidily it holds and changes formation. |
| [Enum.WeaponTechType](squirrel/Enum.WeaponTechType.md) | namespace | The technology family a weapon belongs to; picks which building upgrade applies to it. |
| [Enum.WeaponType](squirrel/Enum.WeaponType.md) | namespace | How a weapon is used. Ordering is load-bearing in the engine; do not reorder it. |
| [Faction](squirrel/Faction.md) | type | A faction. Addressed by its stable faction id, so the reference stays usable for the whole campaign - including after the faction is destroyed, which is a state you can ask about through `status`. |
| [FactionAi](squirrel/FactionAi.md) | type | A faction's campaign AI controller. Held by faction id, so it stays usable outside the aiTurn hook. |
| [FactionAiStats](squirrel/FactionAiStats.md) | type | The campaign AI's absolute picture of one faction. Recomputed at the start of that faction's AI turn, so it is at most one turn stale and a write biases exactly one turn. |
| [FactionAttitude](squirrel/FactionAttitude.md) | type | One faction's AI stance towards one other faction: postures, priorities, diplomacy wants and the point totals behind them. Writing during the calculateLtgd hook is the intended way to steer the campaign AI. |
| [FactionDiplomacy](squirrel/FactionDiplomacy.md) | type | What one faction thinks of another. Directed - read both directions for the symmetric picture. |
| [FactionLtgd](squirrel/FactionLtgd.md) | type | A faction's long-term goal director. Held by faction id, so it stays usable outside the calculateLtgd hook. |
| [FactionPairAiStats](squirrel/FactionPairAiStats.md) | type | The campaign AI's picture of one faction's position relative to another. Not symmetric - (a, b) and (b, a) are different rows. |
| [FactionProductionAi](squirrel/FactionProductionAi.md) | type | A faction's global production controller: the build and recruit priorities every region is seeded from, plus the per-region controllers. |
| [FactionRecord](squirrel/FactionRecord.md) | type | A faction's descr_sm_factions record. Addressed by faction id and alive for the whole process, including for factions that are not in the campaign. Everything on it is database state, not campaign state: it is NOT saved, so every edit has to be re-applied after a load. |
| [FamilyLeaf](squirrel/FamilyLeaf.md) | type | One person as the family scroll draws them: their record, which generation they are in, and who sits next to and under them. Held as the character they show rather than as a pointer, so a leaf you kept keeps meaning that person and reads null once the scroll stops drawing them. |
| [FamilyTree](squirrel/FamilyTree.md) | type | The family tree the family scroll draws for one house. Reachable whether or not the scroll is open, so it is safe to fetch once and keep - `root` is what says which. Everything on it is the DISPLAY structure: who the scroll decided to draw and where. The people themselves are `CharacterRecord`s, reachable from every leaf. |
| [FbxModel](squirrel/FbxModel.md) | type | An .fbx file loaded at runtime. Load it once, then `place()` as many objects from it as you need. Nothing here is saved - re-load on campaign start. |
| [FbxObject](squirrel/FbxObject.md) | type | One placed instance of an `FbxModel`. A decorative prop: it has no collision, nothing can select it, and it is not saved. |
| [Fort](squirrel/Fort.md) | type | A fort. Addressed by the tile it stands on - forts have no stable index. |
| [Guild](squirrel/Guild.md) | type | One guild: which building chain it needs and its three level thresholds. Medieval II only - every guild call reads empty on Rome. |
| [Jihad](squirrel/Jihad.md) | type | The campaign's jihad slot. Same shape as Crusade. |
| [LandMass](squirrel/LandMass.md) | type | A continent or island: the regions reachable from each other by land. |
| [MapImage](squirrel/MapImage.md) | type | A strategy-map overlay: one colour per map tile, painted by region or by tile, then composited over a background image. Reads null once released. |
| [MapResource](squirrel/MapResource.md) | type | A trade resource standing on the map. Addressed by its tile. |
| [MapText](squirrel/MapText.md) | type | A line of text pinned to a strategy-map position. Reads null after `release`. |
| [MapTextFont](squirrel/MapTextFont.md) | type | A font request. Opaque; pass it to `mapText.create`. ⚠ Recorded and ignored - arbitrary system fonts are not rasterised at runtime, so all map text draws in the built-in font. |
| [MercenaryPool](squirrel/MercenaryPool.md) | type | A mercenary pool from descr_mercenaries.txt. Addressed by its index, which the engine already treats as network-safe. |
| [MercenaryPoolUnit](squirrel/MercenaryPoolUnit.md) | type | One hireable entry in a mercenary pool. Addressed by (pool, entry). |
| [Mount](squirrel/Mount.md) | type | One record of descr_mount.txt - the physical description of a mount. Addressed by its record index, which is stable for the process: the database is filled once at startup and never compacted. |
| [MovementExtents](squirrel/MovementExtents.md) | type | The pathfinder's answer to where a character can go: a rectangle of tiles with, for each one, what it costs to get there and how many turns it takes. Most of the rectangle is usually NOT reachable, so test each tile. ⚠ Every read re-asks the question - cheap while the answer is still cached, a fresh flood when it is not. Pull what you need out in one pass; do not keep one across a turn. |
| [NeighbourRegion](squirrel/NeighbourRegion.md) | type | A land frontier between two regions. Addressed by (owning region, slot). |
| [Plaza](squirrel/Plaza.md) | type | A capture point - what the engine calls a battle location. |
| [Port](squirrel/Port.md) | type | A port's land section. Addressed by its tile; the dock is a separate object on a separate tile. |
| [RebelFaction](squirrel/RebelFaction.md) | type | One descr_rebel_factions entry. Addressed by its record index, which is stable for the process and across save/load on the same data files. |
| [RebelFactionStyle](squirrel/RebelFactionStyle.md) | type | A rebel faction's look - banner colour, banner symbol, general models. Parallel to the record and addressed by the same index. |
| [RebelUnit](squirrel/RebelUnit.md) | type | One unit row of one bucket. Addressed as (record, category, slot); the slot does shift when the bucket's count changes, which is the one place a held reference here can start naming a different row. |
| [RebelUnitCategory](squirrel/RebelUnitCategory.md) | type | One unit-category bucket of a rebel faction. Addressed as (record, category); it stays valid across save/load and reads null if the record stops existing. |
| [RecruitmentItem](squirrel/RecruitmentItem.md) | type | One entry on a settlement's recruitment queue, handed to the removeFromUnitQueue hook while it is being removed. Gone afterwards. |
| [Region](squirrel/Region.md) | type | A region of the campaign map. Addressed by id; regions are created with the map and never destroyed. |
| [RegionProductionAi](squirrel/RegionProductionAi.md) | type | What the AI intends to build and recruit in ONE region. Held as (faction, region), so a controller for a region the faction has lost reads null. |
| [Road](squirrel/Road.md) | type | A road on the strategy map. Addressed by its slot in the road manager, which only ever grows. |
| [SeaConnectedRegion](squirrel/SeaConnectedRegion.md) | type | A sea frontier: a region reachable by ship, and the trade it carries. |
| [Settlement](squirrel/Settlement.md) | type | A settlement - a city, a town or a castle. Held as a generation-counted handle, so a reference to one that has since been razed reads as null. |
| [SettlementInfoScroll](squirrel/SettlementInfoScroll.md) | type | The settlement info scroll, while it is open. Reads null when it is not. |
| [SiegeEngine](squirrel/SiegeEngine.md) | type | One siege engine. Addressed by the battle-unique id it already carries, so it survives the engine list being compacted. |
| [Sound](squirrel/Sound.md) | type | A sound file a script loaded. Opaque - pass it back to the `sound` functions. Reads null once released, and ids are never reused. |
| [TerrainFeatures](squirrel/TerrainFeatures.md) | type | The AI's read of the battlefield: the hills worth defending, the ridge lines that bound them, and the playable area's dimensions. |
| [TerrainHill](squirrel/TerrainHill.md) | type | A hill the AI considers worth defending. |
| [TerrainLine](squirrel/TerrainLine.md) | type | One segment of a ridge line. Built when the battle map opens and never moved, so entirely read-only. |
| [Tile](squirrel/Tile.md) | type | One tile of the strategy map. Addressed by its coordinates, so it never goes stale - `valid` means "this coordinate is on the current map". |
| [Trait](squirrel/Trait.md) | type | One trait held by one character - a node of that character's trait list. The reference carries the owning record, so it goes stale when the character loses the trait or the record dies. |
| [TraitLevel](squirrel/TraitLevel.md) | type | One level of one trait definition: its threshold, its localised strings and its attribute effects. |
| [TraitType](squirrel/TraitType.md) | type | One export_descr_character_traits.txt trait definition, shared by every character who has the trait. |
| [UiCardManager](squirrel/UiCardManager.md) | type | What the player currently has selected, and the unit cards along the bottom of the screen. One per game; reach it with `ui.cardManager()`. |
| [UiElement](squirrel/UiElement.md) | type | A node in the game's own (non-ImGui) UI tree: a scroll, a frame, a button, a string. Held as a name path rather than a pointer, so it survives its scroll closing and reopening and reads null while it is shut - never dangling. |
| [Unit](squirrel/Unit.md) | type | One unit inside an army. Held as a generation-counted handle, so a reference to a destroyed unit reads as null. |
| [UnitAiData](squirrel/UnitAiData.md) | type | The battle AI's working notes on one unit: which objective has claimed it, whether the melee manager has taken it over, and where the AI wants it standing. Rewritten every AI tick - read it, do not keep it. |
| [UnitGroup](squirrel/UnitGroup.md) | type | A battle unit group. Groups are pre-allocated slots on an army, so a reference is (army, slot, the slot's reuse counter): it goes stale when the army dies and also when the slot is handed to a different group, so a reference held across a disband reads null rather than naming the new group. |
| [UnitInfoScroll](squirrel/UnitInfoScroll.md) | type | The unit info scroll, while it is open. Reads null when it is not. |
| [UnitType](squirrel/UnitType.md) | type | One record in export_descr_unit: the TYPE a unit is, not a unit. Everything here is live and shared - a write changes the type for every unit of it, everywhere, immediately. The engine saves no change; re-apply from your own state after a load. |
| [Watchtower](squirrel/Watchtower.md) | type | A watchtower. Addressed by its tile. |
| [Weather](squirrel/Weather.md) | type | The live weather block: the fog range, the wind strength and the current precipitation. |
| [WinCondition](squirrel/WinCondition.md) | type | A faction's victory condition, as written in the campaign's victory-conditions file. Read-only throughout. |
| [buildings](squirrel/buildings.md) | namespace | The buildings database. Everything here edits the LIVE database: an edit applies immediately, to every settlement, and is NOT saved - the engine writes no database tables into a save, so a script that changes the database re-applies its changes on load from its own state. Writes run functional checks only: they refuse what would corrupt the engine and allow everything a player merely could not do. |
| [campaignDb](squirrel/campaignDb.md) | namespace | descr_campaign_db, the campaign rules database. Medieval II only - Rome has no such file and every row reads a neutral value and refuses the write there. |
| [campaignDb.extra](squirrel/campaignDb.extra.md) | namespace | 41 further settings from the same file. Every one is a live database value: a write takes effect at the next read, and nothing caches any of them. NOT saved - re-apply after a load. |
| [difficulty](squirrel/difficulty.md) | namespace | What the campaign difficulty currently does. ⚠ DERIVED, not stored: AI_CHEAT_MANAGER recomputes the whole block from the difficulty level at the start of every faction's turn, so every setter here refuses and says so. Read it to find out what the AI is getting; change it by changing the difficulty. |
| [events](squirrel/events.md) | namespace | Event registration. `events.on(name, fn)` attaches a handler to one engine event; handlers compose, run in registration order, and one that throws is logged and does not stop the others. Two families share this table and a script author does not need to care which is which: the engine's own trigger events, which hand the handler a payload object whose fields are read by name, and the hand-placed lifecycle hooks, which have their own argument lists. |
| [fbx](squirrel/fbx.md) | namespace | Runtime .fbx models and the props placed with them. A table rather than an object: there is one registry and it has no state of its own. |
| [game](squirrel/game.md) | namespace | The running game: where it is installed, what its databases say, what is on the map, and the campaign-script bridge. |
| [game.camera](squirrel/game.camera.md) | namespace | The campaign-map camera. |
| [game.displayDb](squirrel/game.displayDb.md) | namespace | The two descr_campaign_db display numbers a script has a real use for. Medieval only - Rome has no campaign database, and both rows refuse there. |
| [game.models](squirrel/game.models.md) | namespace | Extra .cas models on the campaign map, unit sprites and banner symbols. |
| [game.options](squirrel/game.options.md) | namespace | The preferences a script has any business touching. Deliberately short - the graphics and hotseat settings no campaign script has a reason to write are not here. |
| [mapImages](squirrel/mapImages.md) | namespace | Script-created strategy-map overlays. An overlay is one colour per map TILE; `makeTexture` is what turns it into something drawable. |
| [mapText](squirrel/mapText.md) | namespace | Text drawn on the strategy map, anchored to a tile and sized in map tiles so it scales with the camera. Nothing draws outside the campaign map. |
| [mounts](squirrel/mounts.md) | namespace | The descr_mount database: one record per horse, camel, elephant, chariot or scorpion cart the data files declare. Process-lifetime, not campaign state - an edit is NOT saved and has to be re-applied after a load. |
| [rebels](squirrel/rebels.md) | namespace | The rebel factions database - who revolts where, with what, and what it looks like. Everything here edits the LIVE database: an edit applies immediately and is NOT saved, so a script that changes it re-applies from its own state on load. Writes run functional checks only: they refuse what would corrupt the engine (an unknown unit type, a count past the array, a duplicate name) and allow everything a player merely could not do. |
| [scripting](squirrel/scripting.md) | namespace | Information about the engine and the scripting API itself. Available in every phase, before any game exists. |
| [sound](squirrel/sound.md) | namespace | Script-loaded sound effects, played on the game's own channel pool so they obey the volume sliders and stop with everything else. WAV always; OGG/Vorbis and MP3 when the matching Miles ASI decoder is present, which it is in a stock install. No FLAC - there is no decoder for it. |
| [stratMap](squirrel/stratMap.md) | namespace | The strategy map: its dimensions and the roots of everything on it. A table rather than an object, because there is only ever one map and Squirrel table slots cannot be live fields. |
| [ui](squirrel/ui.md) | namespace | The game's own UI: find an element, ask what is selected. This reads and pokes the UI the layout files built - it cannot create any. See the ImGui surface for that. |
| [units](squirrel/units.md) | namespace | The unit-type registry: look records up, and create new ones. A created type is a real export_descr_unit record appended to the table, so the buildings database, descr_strat and the recruitment pools see it with no translation. Create types from the unitDbParsed hook - after the last record is read and before anything derived from the table has run. |
| [vnv](squirrel/vnv.md) | namespace | The traits and ancillaries databases (export_descr_character_traits.txt and export_descr_ancillaries.txt). Process-lifetime records, not campaign state: an edit through one of these is NOT saved and has to be re-applied after a load. |

