import "generalTitles/globals" as globals;
import "generalTitles/helper" as helper;
import "generalTitles/enums" as enums;

//managers
import "generalTitles/managers/TitleManager" as TitleManager;
import "generalTitles/managers/FamilyMemberManager" as FamilyManager;
import "generalTitles/managers/LeaderManager" as LeaderManager;

local p = helper.p;

// for skipping 'BecomesFactionLeader' event trigger at start of new campaign
local dataBuildAviable = true;

// Forward declarations
local scriptInit;
local handlePromotion;
local handleDegradation;
local campLoaded = false;
local handleChildBirth;
local handleMarriage;
local handleDeath;
local leaderCountsInit;

// --------------------------------------------------------
// EVENTS


::events.on("newGameLoaded", function() {
	scriptInit();
});

::events.on("newGameStart", function(){
	// on new game start, set this to false
	dataBuildAviable = false;
});


::events.on("AcquiredAncillary", function(event) {
	p("AcquiredAncillary event hit.");

	local general = event.characterRecord;


	if (general == null) {
		p("AcquiredAncillary event has no character record.");
		return;
	}

	if (!(::game.evaluateCondition("IsGeneral"))) {
		p("Character is not a general.");
		return;
	}

	local anciKey: string = event.acquiredAncillary;
	p($"Anclilary key: '{anciKey}'")
	TitleManager.generalRecivedAnci(general, anciKey);

});

::events.on(("characterDied") function(event) {
	p("characterDied event hit.");
	handleDeath(event);
});

::events.on("CharacterMarries", function(event) {
	p("CharacterMarries event hit.");
	handleMarriage(event);
});

::events.on("CharacterMarriesPrincess", function(event) {
	p("CharacterMarriesPrincess event hit.");
	handleMarriage(event);
});

::events.on("Birth", function(event) {
	p("Birth event hit.");
	handleChildBirth(event);
});

::events.on("BecomesFactionLeader", function(event) {
	p("BecomesFactionLeader event hit.");
	handlePromotion(event, true);
});

::events.on("BecomesFactionHeir", function(event) {
	p("BecomesFactionHeir event hit.");
	handlePromotion(event);
});

::events.on("CeasedFactionHeir", function(event) {
	p("CeasedFactionHeir event hit.");
	handleDegradation(event);
});

::events.on("CeasedFactionLeader", function(event) {
	p("CeasedFactionLeader event hit.");
	handleDegradation(event, true);
});

// --------------------------------------------------------
// FUNCTIONS

scriptInit = function() {
	p("Initializing persistent data.");

	//setup consts
	let byNameHideMode: number = enums.LastNameHide.None;
	let byNameCharLimit: number = 38;	

	//clone tables
	local anciIgnoreClone = helper.deepClone(globals.descr_tables[globals.anciIgnore]);
	local anciTypesClone = helper.deepClone(globals.descr_tables[globals.anciTypes]);
	local anciByNamesClone = helper.deepClone(globals.descr_tables[globals.anciByNames]);
	local anciOverridesClone = helper.deepClone(globals.descr_tables[globals.anciOverrides]);
	local anciLevelsClone = helper.deepClone(globals.descr_tables[globals.anciLevels]);
	local anciCountsClone = helper.deepClone(globals.descr_tables[globals.anciCounts]);
	local leaderCountsClone = helper.deepClone(globals.descr_tables[globals.leaderCounts]);
	local leaderIgnoreClone = helper.deepClone(globals.descr_tables[globals.leaderIgnore]);

	if (!(globals.PERSISTENT_ROOT in ::persistent)) {
		::persistent[globals.PERSISTENT_ROOT] <- {
			//consts
			[globals.DEFAULT_LEVEL_KEY] = globals.DEFAULT_LEVEL,
			[globals.BYNAME_HIDE_CHAR_KEY] = byNameCharLimit,
			[globals.BYNAME_MODE_KEY] = byNameHideMode,

			// variables
			["label_sequence"] = 0,

			// const tables
			[globals.anciIgnore] = anciIgnoreClone,
			[globals.anciTypes] = anciTypesClone,
			[globals.anciByNames] = anciByNamesClone,
			[globals.anciOverrides] = anciOverridesClone,
			[globals.anciLevels] = anciLevelsClone,
			[globals.leaderIgnore] = leaderIgnoreClone,
			
			// mutable tables
			[globals.currentTitleHolders] = {},
			[globals.displayedTitleOfGeneral] = {},
			[globals.savedGeneralLastNames] = {},
			[globals.aliveTitleHolderTrack] = {},
			[globals.titleHolderCounts] = anciCountsClone,
			[globals.factionLeaderCounts] = leaderCountsClone,
			[globals.leaderCountHolderTrack] = {},


		};
		globals.persistentRef.data = ::persistent[globals.PERSISTENT_ROOT];
	}
	dataBuildAviable = true;
	leaderCountsInit();

	p("Persistent data initialized.");
};

handlePromotion = function(event, isLeader: bool = false) {
	if(dataBuildAviable == false)
		return;

	local general = event.characterRecord;
	if(general == null){
		p("General is null. Skipping");
	}
	

	TitleManager.refreshTitle(general)
	if(!isLeader)
		return;
	local faction: instance = event.faction;
	LeaderManager.addCountToLeader(general, faction);
};

handleDegradation = function(event, isLeader: bool = false) {
	local general = event.characterRecord;
	if(!(general.isAlive)){
		p($"Character {general.displayName} is not alive.")
		return;
	}
	if(isLeader){
		LeaderManager.removeCountFromLeader(general);
	}

	TitleManager.refreshTitle(general)
}

handleChildBirth = function(event){
	local child: instance = event.characterRecord;
	local parent: instance = child.parent;
	FamilyManager.handle(parent, child);
}

handleMarriage = function(event){
	local general: instance = event.characterRecord;
	local spouse: instance = general.spouse;
	FamilyManager.handle(general, spouse);
}

handleDeath = function(event){
	if(dataBuildAviable == false)
		return;

	if (!(::game.evaluateCondition("IsGeneral"))) {
		p("Character is not a general.");
		return;
	}

	if(!"characterRecored" in event)
		return;

	local general = event.characterRecord;

	//TitleManager.refreshTitle();
	TitleManager.handleDeath(general);
	LeaderManager.handleDeath(general);
}

leaderCountsInit = function(){
	p("Leader counts start initing");
	local factionCount = ::game.factionCount();
	p("FactionCount: " + factionCount);

	for(local i = 0; i < factionCount; i++) {
		local faction = ::game.faction(i);
		p("Faction name: " + faction.name);
		
		if(faction.name == "slave")
			return;

		if(faction.status != 0){
			p("Faction status is not alive")
			continue;
		}
		local factionLeader = faction.leader;
		p("Faction leader displayFirstName: " + factionLeader.displayFirstName);
		LeaderManager.addCountToLeader(factionLeader, faction);
	}
}
