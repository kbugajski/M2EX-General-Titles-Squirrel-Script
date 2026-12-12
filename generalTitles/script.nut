import "generalTitles/globals" as globals;
import "generalTitles/helper" as helper;
import "generalTitles/enums" as enums;

//managers
import "generalTitles/managers/TitleManager" as TitleManager;
import "generalTitles/managers/FamilyMemberManager" as FamilyManager;
import "generalTitles/managers/LeaderManager.nut" as LeaderManager;

local p = helper.p;

// Forward declarations
local scriptInit;
local handlePromotion;
local handleDegradation;
local campLoaded = false;
local handleChildBirth;
local handleMarriage;
local handleDeath;

// --------------------------------------------------------
// EVENTS


::events.on("newGameLoaded", function() {
	scriptInit();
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

	//clone d_anciCounts
	local anciCountsClone = {};
	foreach (anci, namesTable in globals.descr_tables[globals.anciCounts]) {
        anciCountsClone[anci] <- clone namesTable;
    }

	local leaderCountsClone = {};
	foreach (count, namesTable in globals.descr_tables[globals.leaderCounts]) {
        anciCountsClone[count] <- clone namesTable;
    }

	if (!(globals.PERSISTENT_ROOT in ::persistent)) {
		::persistent[globals.PERSISTENT_ROOT] <- {
			//consts
			[globals.DEFAULT_LEVEL_KEY] = globals.DEFAULT_LEVEL,
			[globals.BYNAME_HIDE_CHAR_KEY] = byNameCharLimit,
			[globals.BYNAME_MODE_KEY] = byNameHideMode,

			// variables
			["label_sequence"] = 0,

			// const tables
			[globals.anciIgnore] = globals.descr_tables[globals.anciIgnore],
			[globals.anciTypes] = globals.descr_tables[globals.anciTypes],
			[globals.anciByNames] = globals.descr_tables[globals.anciByNames],
			[globals.anciOverrides] = globals.descr_tables[globals.anciOverrides],
			[globals.anciLevels] = globals.descr_tables[globals.anciLevels],
			[globals.leaderIgnore] = globals.descr_tables[globals.leaderIgnore],
			
			// mutable tables
			[globals.currentTitleHolders] = {},
			[globals.displayedTitleOfGeneral] = {},
			[globals.savedGeneralLastNames] = {},
			[globals.aliveTitleHolderTrack] = {},
			[globals.titleHolderCounts] = anciCountsClone,
			[globals.factionLeaderCounts] = leaderCountsClone,
			[globals.factionLeaderCountsTrack] = {},


		};
		globals.persistentRef.data = ::persistent[globals.PERSISTENT_ROOT];
	}


	p("Persistent data initialized.");
};

handlePromotion = function(event, isLeader: bool = false) {
	local general = event.characterRecord;
	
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
	local general = event.characterRecord;

	if (!(::game.evaluateCondition("IsGeneral"))) {
		p("Character is not a general.");
		return;
	}
	//TitleManager.refreshTitle();
	TitleManager.handleDeath(general);
	LeaderManager.handleDeath(general);
}

