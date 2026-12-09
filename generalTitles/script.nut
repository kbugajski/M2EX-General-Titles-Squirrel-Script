import "generalTitles/globals.nut" as globals;
import "generalTitles/managers/TitleManager.nut" as TitleManager;
import "generalTitles/helper.nut" as helper;

local p = helper.p;

// Forward declarations
local scriptInit;
local handlePromotion;
local handleDegradation;
local campLoaded = false;

// --------------------------------------------------------
// EVENTS
::events.on("newGameStart", function(){
	campLoaded = false;
});


::events.on("newGameLoaded", function() {
	campLoaded = true;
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

	local anciKey: string = event.acquiredAncillary.name;
	TitleManager.generalRecivedAnci(general, anciKey);

});


::events.on("BecomesFactionLeader", function(event) {
	if(!campLoaded)
		return;
	if(::persistent)
	p("BecomesFactionLeader event hit.");
	handlePromotion(event);
});


::events.on("BecomesFactionHeir", function(event) {
	if(!campLoaded)
	return;
	p("BecomesFactionHeir event hit.");

	handlePromotion(event);
});

::events.on("CeasedFactionHeir", function(event) {
	p("CeasedFactionHeir event hit.");
	handleDegradation(event);
});

::events.on("CeasedFactionLeader", function(event) {
	p("CeasedFactionLeader event hit.");
	handleDegradation(event);
});

// --------------------------------------------------------
// INITIALIZATION

scriptInit = function() {
	p("Initializing persistent data.");

	//clone d_anciCounts
	local anciCountsClone = {};
	foreach (anci, namesTable in globals.descr_tables[globals.anciCounts]) {
        anciCountsClone[anci] <- clone namesTable;
    }

	if (!(globals.PERSISTENT_ROOT in ::persistent)) {
		::persistent[PERSISTENT_ROOT] <- {
			//consts
			DEFAULT_LEVEL = globals.DEFAULT_TITLE_LEVEL
			labelPerfix = globals.labelPerfix,

			// variables
			[globals.label_sequence] = 0,

			// const tables
			[globals.anciIgnore] = globals.descr_tables[anciIgnore],
			[globals.anciTypes] = globals.descr_tables[anciTypes],
			[globals.anciByNames] = globals.descr_tables[anciByNames],
			[globals.anciOverrides] = globals.descr_tables[anciOverrides],
			[globals.anciLevels] = globals.descr_tables[anciLevels],
			
			// mutable tables
			[globals.currentTitleHolders] = {},
			[globals.displayedTitleOfGeneral] = {},
			[globals.savedGeneralLastNames] = {},
			[globals.aliveTitleHolderTrack] = {},
			[globals.titleHolderCounts] = anciCountsClone,

		};
	}
	p("Persistent data initialized.");
};



handlePromotion = function(event) {
	TitleManager.refreshTitle(event.characterRecord)
};

handleDegradation = function(event) {
	TitleManager.refreshTitle(event.characterRecord)
}

