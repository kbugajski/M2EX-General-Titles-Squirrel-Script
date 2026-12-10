import "generalTitles/globals" as globals;
import "generalTitles/managers/TitleManager" as TitleManager;
import "generalTitles/helper" as helper;

local p = helper.p;

// Forward declarations
local scriptInit;
local handlePromotion;
local handleDegradation;
local campLoaded = false;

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

	p($"Acquireld anicllary '{event.acquiredAncillary}'")
	local anciKey: string = event.acquiredAncillary;
	TitleManager.generalRecivedAnci(general, anciKey);

});


::events.on("BecomesFactionLeader", function(event) {

	p("BecomesFactionLeader event hit.");
	handlePromotion(event);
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
		::persistent[globals.PERSISTENT_ROOT] <- {
			//consts
			[globals.DEFAULT_LEVEL_KEY] = globals.DEFAULT_LEVEL,

			// variables
			["label_sequence"] = 0,

			// const tables
			[globals.anciIgnore] = globals.descr_tables[globals.anciIgnore],
			[globals.anciTypes] = globals.descr_tables[globals.anciTypes],
			[globals.anciByNames] = globals.descr_tables[globals.anciByNames],
			[globals.anciOverrides] = globals.descr_tables[globals.anciOverrides],
			[globals.anciLevels] = globals.descr_tables[globals.anciLevels],
			
			// mutable tables
			[globals.currentTitleHolders] = {},
			[globals.displayedTitleOfGeneral] = {},
			[globals.savedGeneralLastNames] = {},
			[globals.aliveTitleHolderTrack] = {},
			[globals.titleHolderCounts] = anciCountsClone,

		};
		globals.persistentRef.data = ::persistent[globals.PERSISTENT_ROOT];
	}


	p("Persistent data initialized.");
};

handlePromotion = function(event) {
	TitleManager.refreshTitle(event.characterRecord)
};

handleDegradation = function(event) {
	TitleManager.refreshTitle(event.characterRecord)
}

