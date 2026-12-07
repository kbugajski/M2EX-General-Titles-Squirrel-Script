local helpers = require("generalTitles/helpers/helper");

// descr files load
local anciIgnore = require("generalTitles/data/descr_ignore_ancillaries");
local anciTypes = require("generalTitles/data/descr_ancillary_types");
local anciLevels = require("generalTitles/data/descr_ancillaries_levels");
local anciCounts = require("generalTitles/data/descr_ancillaries_name_counts");
local anciOverrides = require("generalTitles/data/descr_ancillaries_displayName_overrides");

//helpers setup
local p = helpers.p;
local stringChopByLeft = helpers.stringChopByLeft;
local stringChopFromRightTillChar = helpers.stringChopFromRightTillChar;
local getRomanicNumber = helpers.getRomanicNumber;

//local TITLE_ANCILLARY_TYPE = "dearmad_her";

// Persistent data keys
const PERSISTENT_ROOT = "genTitles";
local persist = ::persistent[PERSISTENT_ROOT];

// label sequence perfix
const labelPerfix = "genTitles_seq_";

// Forward declarations
local scriptInit;
local getCharacterTitleAncillaries;
local getCharacterTitleAncillaryCount;
local transferTitleToGeneral;
local applyTitleToGeneral;
local removeTitleFromGeneral;
local handlePromotion;
local appendAndGetCount;
local setCharacterLabel;
local getAnciOfHightestLevel;


// --------------------------------------------------------
// INITIALIZATION

scriptInit = function() {
	p("Initializing persistent data.");

	if (!(PERSISTENT_ROOT in ::persistent)) {
		::persistent[PERSISTENT_ROOT] <- {
			//constants
			DEFAULT_LEVEL = anciLevels.DEFAULT_TITLE_LEVEL

			//variables
			label_sequence = 0,

			//runtime tables
			currentTitleHolders = {},
			titleHolderCounts = {},
			aliveTitleHolderTrack = {},

			//descr data tables (constant)
			anciIgnore = anciIgnore.data,
			anciLevels = anciLevels.data,
			anciTypes = anciTypes.data,
			anciCounts = anciCounts.data,
			anciOverrides = anciOverrides.data
		};
	}
	p("Persistent data initialized.");
};


// --------------------------------------------------------
// CHARACTER / ANCILLARY HELPERS

getCharacterTitleAncillaries = function(general) {
	local result = [];

	if (general == null) {
		return result;
	}

	for (local i = 0; i < general.ancillaryCount; i += 1) {
		local ancillary = general.getAncillary(i);

		local isType = persist.anciTypes[ancillary.type];
		if (isType != null) {
			result.append(ancillary.name);
		}
	}

	return result;
};


getCharacterTitleAncillaryCount = function(general) {
	return getCharacterTitleAncillaries(general).len();
};


// --------------------------------------------------------
// TITLE NAME HELPERS

applyTitleToGeneral = function(general, ancillaryName, count, IgnoreEnum = AncillaryIgnoreModeEnum.NoIgnore) {
	if (general == null) {
		p("General is null.Returnig");
		return;
	}

	if (IgnoreEnum == AncillaryIgnoreModeEnum.Default) {
		p("IngoreEnum is Default. Returning.")
		return;
	}

	local ancillary = ::vnv.ancillary(ancillaryName);


	local romanCount = null;

	if (IgnoreEnum != AncillaryIgnoreModeEnum.NoCount) {
		p("Ignore is not NoCount")
		romanCount = getRomanicNumber(count);
	}

	general.shortName = ancillary.displayName + " " +
		general.displayName;

	if (romanCount != null) {
		p("Roman count is " + romanCount);
		general.shortName += " " + romanCount;
	}

	p("Applied title '" + ancillary.displayName +
		"' to " + general.displayName +
		". New short name: " + general.shortName);
};


removeTitleFromGeneral = function(general, ancillaryName) {
	if (general == null) {
		p("Cannot remove title: character record is null.");
		return;
	}

	if (general.isAlive == false) {
		p("Cannot remove title from dead general '" +
			general.displayName + "'.");
		return;
	}


	local ancillary = ::vnv.ancillary(ancillaryName);
	local overrided = ::persist.anciOverrides[ancillary.name];
	local titleDisplayName = overrided != null ? overrided : ancillary.displayName
	local ignore = persist.anciIgnore[ancillary.name];
	local isNoCount = ignore == null || ignore != AncillaryIgnoreModeEnum.NoCount ? false : true;

	p("Removing title '" + titleDisplayName +
		"' from " + general.displayName + ".");

	// Remove the title prefix and its Roman numeral suffix if exists.
	// These helpers are retained from the original implementation.
	general.shortName = stringChopByLeft(
		general.displayFirstName,
		titleDisplayName.len() + 1
	);

	// if NoCount mode is off, chop off roman counr suffix
	if (!isNoCount) {
		general.shortName = stringChopFromRightTillChar(
			general.displayFirstName,
			' '
		);
	}


	// If the character has another title ancillary, display that title.
	// Exclude the title being removed: the ancillary may still be present
	// on the character when this event runs.
	local remainingAncillaries = getCharacterTitleAncillaries(general);

	local nextAncillaryName = getAnciOfHightestLevel(remainingAncillaries);

	if (nextAncillaryName == null) {
		p("No other title ancillaries remain on " +
			general.displayName + ".");
		return;
	}

	local count = appendAndGetCount(general, nextAncillaryName);
	applyTitleToGeneral(general, nextAncillaryName, isNoCount);
};

//pick highest anci that from ancis in passed argument
getAnciOfHightestLevel = function(currentAnciName, remainingAncillaries) {
	local defaultLevel = persist.DEFAULT_LEVEL;
	local nextAncillaryName = null;
	local highestLevelValue = null;
	local returnHighestAnciName = null;

	foreach(remainingAncillaryName in remainingAncillaries) {
		// if anci same as current (old one ), skip
		if (remainingAncillaryName == currentAnciName)
			continue;

		local currAnciLevel = ::persist.anciLevels[remainingAncillaryName];
		currAnciLevel = currAnciLevel != null ? currAnciLevel : defaultLevel;

		if (highestLevelValue == null) {
			highestLevelValue = currAnciLevel;
			returnHighestAnciName = remainingAncillaryName;
		}

		if (currAnciLevel > highestLevelValue) {
			returnHighestAnciName = remainingAncillaryName;
			highestLevelValue = currAnciLevel;

		}
	}
	return returnHighestAnciName;
}

// --------------------------------------------------------
// TITLE HOLDER MANAGEMENT

transferTitleToGeneral = function(ancillaryName, newHolder) {
	local currentHolders = ::persistent.genTitles.currentTitleHolders;

	//check if newHolder has a label
	if (newHolder.label == null || newHolder.label == "") {

	}

	if (ancillaryName in currentHolders) {
		local previousHolderLabel = currentHolders[ancillaryName];

		if (previousHolderLabel == newHolder.label) {
			p("Character already holds title '" + ancillaryName + "'.");
			return;
		}

		p("Transferring title '" + ancillaryName +
			"' to " + newHolder.displayName + ".");

		removeTitleFromGeneral(previousHolderLabel, ancillaryName);
		currentHolders[ancillaryName] = newHolder.label;
		return;
	}

	p("Registering first holder of title '" + ancillaryName + "'.");
	currentHolders[ancillaryName] <- newHolder.label;
};


handlePromotion = function(event) {
	local general = event.characterRecord;

	if (general == null) {
		p("Promotion event has no character record.");
		return;
	}

	local currentHolders = ::persistent.genTitles.currentTitleHolders;

	// Do not modify a table while iterating over it. Collect the keys first.
	local titlesToRemove = [];

	foreach(ancillaryName, holder in currentHolders) {
		if (holder == general.label) {
			titlesToRemove.append(ancillaryName);
		}
	}

	foreach(ancillaryName in titlesToRemove) {
		p("General '" + general.displayName +
			"' is no longer eligible to hold title '" +
			ancillaryName + "'.");

		removeTitleFromGeneral(general, ancillaryName);
		currentHolders.remove(ancillaryName);
	}
};


setCharacterLabel = function(character) {
	local seq = persist.label_sequence;
	character.label = labelPerfix + "_" + seq;
	persist.label_sequence = seq + 1;
	p("Character new label: " + character.label);
}

// --------------------------------------------------------
// TITLE HOLDER NUMBERING

appendAndGetCount = function(general, ancillaryName, isNoCount = false) {
	local aliveTrack = persist.aliveTitleHolderTrack;
	local titleCounts = persist.titleHolderCounts;

	if (!(ancillaryName in aliveTrack)) {
		aliveTrack[ancillaryName] <- {};
	}

	if (!(ancillaryName in titleCounts) && !isNoCount) {
		titleCounts[ancillaryName] <- {};
	}

	local holdersForTitle = aliveTrack[ancillaryName];
	local deadHolders = [];

	// If this exact character has held the title before and is still alive,
	// retain their previously assigned Roman numeral.
	foreach(holder, count in holdersForTitle) {
		if (holder == general.label) {
			return count;
		}

		if (holder.isAlive == false) {
			deadHolders.append(holder);
		}
	}

	foreach(deadHolder in deadHolders) {
		holdersForTitle.remove(deadHolder);
	}

	// Counts are grouped by the character's current short name.
	local name = general.shortName;

	if(isNoCount!){
		local countsForTitle = titleCounts[ancillaryName];
		local count = 1;

	}

	if (name in countsForTitle) {
		countsForTitle[name] += 1;
		count = countsForTitle[name];
	} else {
		countsForTitle[name] <- count;
	}

	holdersForTitle[general] <- count;

	p("Assigned title count " + count +
		" to " + general.displayName +
		" for title '" + ancillaryName + "'.");

	return count;
};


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

	if (general.isHeir() || general.isLeader()) {
		p("Character is faction leader or heir. No title assigned.");
		return;
	}

	local ancillary = ::vnv.ancillary(event.acquiredAncillary);

	if (ancillary.type != TITLE_ANCILLARY_TYPE) {
		p("Acquired ancillary is not a title.");
		return;
	}

	// This implementation expects a general to hold no more than one
	// title ancillary at a time.
	if (getCharacterTitleAncillaryCount(general) > 1) {
		p("General already has another title ancillary.");
		return;
	}

	transferTitleToGeneral(ancillary.name, general);

	local count = appendAndGetCount(general, ancillary.name);
	applyTitleToGeneral(general, ancillary.name, count);
});


::events.on("BecomesFactionLeader", function(event) {
	p("BecomesFactionLeader event hit.");
	handlePromotion(event);
});


::events.on("BecomesFactionHeir", function(event) {
	p("BecomesFactionHeir event hit.");
	handlePromotion(event);
});