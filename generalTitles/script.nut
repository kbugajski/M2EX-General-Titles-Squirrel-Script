from "api.d.nut" import *

enum AncillaryIgnoreModeEnum {
	NoIgnore = 0, // dont ignore, used as default ignore argument value in function, that applies title to general (important)
	Default = 1, // ignore, dont apply title to general at all
	NoCount = 2// ignore, dont add romanic count suffix, but still add title prefix to character name
}

local helpers = require("generalTitles/helpers/helper");

// descr files load
local f_anciIgnore = require("generalTitles/data/descr_ancillaries_ignore");
local f_anciTypes = require("generalTitles/data/descr_ancillary_types");
local f_anciLevels = require("generalTitles/data/descr_ancillaries_levels");
local f_anciCounts = require("generalTitles/data/descr_ancillaries_name_counts");
local f_anciOverrides = require("generalTitles/data/descr_ancillaries_displayName_overrides");

local d_anciIgnore = f_anciIgnore.data;
local d_anciTypes = f_anciTypes.data;
local d_anciLevels = f_anciLevels.data;
local d_anciCounts = f_anciCounts.data;
local d_anciOverrides = f_anciOverrides.data;

//helpers setup
local p = helpers.p;
local get = helpers.getNullable;
local stringChopByLeft = helpers.stringChopByLeft;
local stringChopFromRightTillChar = helpers.stringChopFromRightTillChar;
local getRomanicNumber = helpers.getRomanicNumber;

//local TITLE_ANCILLARY_TYPE = "dearmad_her";

// Persistent data keys
const PERSISTENT_ROOT = "genTitles";
local pers;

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
local handleDegradation;
local appendAndGetCount;
local setCharacterLabel;
local getCharacterHighestLevelTitle;
local getAliveGeneralCount;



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

	if (!(ancillary.type in pers["anciTypes"])) {
		p("Acquired ancillary is not a title.");
		return;
	}

	local ancillaryIgnore = null;
	if (ancillary.name in pers.anciIgnore) {
		ancillaryIgnore = pers.anciIgnore[ancillary.name];
	}

	if(general.label == null || general.label == "")
		setCharacterLabel(general);

	local isNoCount = false;
	p($"AncillaryIgnore value: {ancillaryIgnore}");
	if (ancillaryIgnore != null) {
		if (ancillaryIgnore == AncillaryIgnoreModeEnum.Default)
			return;
		else if (ancillaryIgnore == AncillaryIgnoreModeEnum.NoCount){
			p("isNoCount = true");
			isNoCount = true;
		}
	}

	local highestAnci = null
	local generalTitles = getCharacterTitleAncillaries(general);
	local titleCount = generalTitles.len();
	if (titleCount > 1) {
		highestAnci = getCharacterHighestLevelTitle(generalTitles);
	} else {
		highestAnci = ancillary.name;
	}

	p($"Highest anci: {highestAnci}, acquired acni: {ancillary.name}");

	local count = null;
	if (isNoCount == false){
		count = appendAndGetCount(general, ancillary.name, isNoCount)
	}

	p($"Count: {count}");
	p($"Title count: {titleCount}");
	if (highestAnci == ancillary.name) {
		p("highestAnci == ancillary.name -> true");
		if (titleCount > 1) {
			local currentAttachedTilte = pers.displayedTitleOfgeneral[general.label];
			removeTitleFromGeneral(general.label, currentAttachedTilte, false);
		}
		applyTitleToGeneral(general, ancillary.name, count, ancillaryIgnore);
	}


	transferTitleToGeneral(ancillary.name, general);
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
	foreach (anci, namesTable in d_anciCounts) {
        anciCountsClone[anci] <- clone namesTable;
    }

	if (!(PERSISTENT_ROOT in ::persistent)) {
		::persistent[PERSISTENT_ROOT] <- {
			label_sequence = 0,
			currentTitleHolders = {},
			titleHolderCounts = anciCountsClone,
			aliveTitleHolderTrack = {},
			displayedTitleOfgeneral = {},
			anciIgnore = d_anciIgnore,
			anciLevels = d_anciLevels,
			anciTypes = d_anciTypes,
			anciOverrides = d_anciOverrides,
			DEFAULT_LEVEL = f_anciLevels.DEFAULT_TITLE_LEVEL
		};
	}

	pers = ::persistent[PERSISTENT_ROOT];

	p("Persistent data initialized.");
};


// --------------------------------------------------------
// CHARACTER / ANCILLARY HELPERS

getCharacterTitleAncillaries = function(general : ) {
	local result = [];

	if (general == null) {
		return result;
	}

	for (local i = 0; i < general.ancillaryCount; i += 1) {
		local ancillary = general.getAncillary(i);

		if (ancillary.type in pers.anciTypes) {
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

applyTitleToGeneral = function(general, ancillaryName, count, IgnoreEnum) {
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

	if (IgnoreEnum != AncillaryIgnoreModeEnum.NoCount && count != null) {
		p("Ignore is not NoCount")
		romanCount = getRomanicNumber(count);
	}

	if (general.label == null || general.label == "")
		setCharacterLabel(general);

	if (!(general.label in pers.displayedTitleOfgeneral)) {
		pers.displayedTitleOfgeneral[general.label] <- ancillary.name;
	} else {
		pers.displayedTitleOfgeneral[general.label] = ancillary.name;
	}
	p("Changed displayedTitleOfGeneral key '" + general.label + "' with value: " + ancillary.name);

	local title_str = ancillary.displayName;
	if(ancillary.name in pers.anciOverrides){
		title_str = pers.anciOverrides[ancillary.name];
	}

	general.shortName = title_str + " " +
		general.displayFirstName;

	if (romanCount != null) {
		p("Roman count is " + romanCount);
		general.shortName += " " + romanCount;
	}

	p("Applied title '" + title_str +
		"' to " + general.displayName +
		". New short name: " + general.shortName);
};


removeTitleFromGeneral = function(generalLabel, ancillaryName, applyReplacement = false) {
	if (generalLabel == null || generalLabel == "") {
		p("Cannot remove title - generalLabel is null or empty.");
		return;
	}

	local c = ::game.campaign();
	local general = c.findCharacterByLabel(generalLabel);

	if (general == null) {
		p("General is null. Returning.");
		return
	}

	if (general.isAlive == false) {
		p("Cannot remove title from dead general '" +
			general.displayName + "'.");
		return;
	}

	local ancillary = ::vnv.ancillary(ancillaryName);

	local currDisplatedTitle = null;
	if (general.label in pers.displayedTitleOfgeneral) {
		currDisplatedTitle = pers.displayedTitleOfgeneral[general.label];
	}

	if (currDisplatedTitle != ancillary.name) {
		p("Current displayed title for general with label: " + general.label + " does not have this anci: " + ancillary.name + ",but this: " + currDisplatedTitle);
		return;
	}


	local overrided = null;
	if (ancillary.name in pers.anciOverrides) {
		overrided = pers.anciOverrides[ancillary.name];
	}

	local titleDisplayName = overrided != null ? overrided : ancillary.displayName

	local ignore = null;
	if (ancillary.name in pers.anciIgnore) {
		ignore = pers.anciIgnore[ancillary.name];
	}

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


	if(!applyReplacement){
		p("Replacement skipped.");
		return;
	}
	// If the character has another title ancillary, display that title.
	// Exclude the title being removed: the ancillary may still be present
	// on the character when this event runs.
	local remainingAncillaries = getCharacterTitleAncillaries(general);

	local nextAncillaryName = getCharacterHighestLevelTitle(remainingAncillaries);

	if (nextAncillaryName == null) {
		p("No other title ancillaries remain on " +
			general.displayName + ".");
		return;
	}

	local count = appendAndGetCount(general, nextAncillaryName);
	applyTitleToGeneral(general, nextAncillaryName, count, isNoCount);
};

//pick highest anci that from ancis in passed argument
getCharacterHighestLevelTitle = function(remainingAncillaries) {
	local defaultLevel = pers.DEFAULT_LEVEL;
	local nextAncillaryName = null;
	local highestLevelValue = null;
	local returnHighestAnciName = null;

	foreach(remainingAncillaryName in remainingAncillaries) {




		local currAnciLevel = null;

		if (remainingAncillaryName in pers.anciLevels) {
			currAnciLevel = pers.anciLevels[remainingAncillaryName];
		}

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
	p("TransferTitleTogerner hit")
	local currentHolders = pers.currentTitleHolders;

	//check if newHolder has a label
	if (newHolder.label == null || newHolder.label == "") {
		setCharacterLabel(newHolder);
	}

	if (ancillaryName in currentHolders) {
		local previousHolderLabel = currentHolders[ancillaryName];
		p("Previous holder label:" + previousHolderLabel)

		if (previousHolderLabel == newHolder.label) {
			p("Character already holds title '" + ancillaryName + "'.");
			return;
		}

		p("Transferring title '" + ancillaryName +
			"' to " + newHolder.displayName + ".");

		if (pers.displayedTitleOfgeneral[previousHolderLabel] == ancillaryName)
			removeTitleFromGeneral(previousHolderLabel, ancillaryName, true);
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

	if (!([PERSISTENT_ROOT] in::persistent)) {
		p("Persistent table not initalized. Returning");
		return;
	}
	local currentHolders = pers.currentTitleHolders;

	// Do not modify a table while iterating over it. Collect the keys first.
	local titlesToRemove = [];

	foreach(ancillaryName, holder in currentHolders) {
		if (holder == general.label) {
			titlesToRemove.append(ancillaryName);
		}
	}

	local highest_anci = getCharacterHighestLevelTitle(titlesToRemove);

	if (highest_anci == null)
		return;

	removeTitleFromGeneral(general, highest_anci);
};

handleDegradation = function(event) {
	local general = event.characterRecord;

	if (general == null) {
		p("Promotion event has no character record.");
		return;
	}

	if (!([PERSISTENT_ROOT] in::persistent)) {
		p("Persistent table not initalized. Returning");
		return;
	}

	local characterTitles = getCharacterTitleAncillaries(general);

	if(characterTitles.len() == 0)
		return;

	local anci = getCharacterHighestLevelTitle(characterTitles);

	local ignoreMode = get(pers.anciIgnore, anci);

	if(ignoreMode != null && ignoreMode == AncillaryIgnoreModeEnum.Default)
		return;

	local count = null;
	if(ignoreMode == null || ignoreMode == AncillaryIgnoreModeEnum.NoIgnore){
		local anciNameCounts = get(pers.titleHolderCounts, general.displayFirstName);

		//cuz general has such ancillary in the first place, assume his name count exist in table (unsafe, could make your PC explode)
		count = getAliveGeneralCount(general, anci);
	}

	applyTitleToGeneral(general, anci, count, ignoreMode);

}

setCharacterLabel = function(character) {
	local seq = pers.label_sequence;
	character.label = labelPerfix + "_" + seq;
	pers.label_sequence = seq + 1;
	p("Character new label: " + character.label);
}

// --------------------------------------------------------
// TITLE HOLDER NUMBERING

appendAndGetCount = function(general, ancillaryName, isNoCount = false) {

	local aliveTrack = pers.aliveTitleHolderTrack;
	local titleCounts = pers.titleHolderCounts;

	if (!(ancillaryName in aliveTrack)) {
		aliveTrack[ancillaryName] <- {};
	}

	if (!(ancillaryName in titleCounts) && !isNoCount) {
		titleCounts[ancillaryName] <- {};
	}

	local holdersForTitle = aliveTrack[ancillaryName];
	local deadHolders = [];
	local returnCount = null;

	local c = ::game.campaign();


	// If this exact character has held the title before and is still alive,
	// retain their previously assigned Roman numeral.
	p("Holders for title " + ancillaryName + "walkthrough");
	p("General label: " + general.label);
	foreach(holder, count in holdersForTitle) {
		p("Holder: " + holder + ", count: " + count);
		if (holder == general.label) {

			returnCount = count;
			continue;
		}

		local characterByLabel = c.findCharacterByLabel(holder);

		if (characterByLabel == null) {
			p("General is null. Returning.");
		} else if (characterByLabel.isAlive == false) {
			deadHolders.append(holder);
		}
	}

	foreach(deadHolder in deadHolders) {
		p("Removeing dead holder: " + deadHolder);
		holdersForTitle.$rawdelete(deadHolder);
	}

	//if returnCount is not null, return it
	if (returnCount != null)
		return returnCount;
	else
		returnCount = 1;

	// Counts are grouped by the character's current short name.
	local name = general.displayFirstName;
	p("General displayname: " + name);
	if (!isNoCount) {
		local countsForTitle = titleCounts[ancillaryName];
		if (name in countsForTitle) {
			p("Name '" + name + "' found, oldCount:" + countsForTitle[name]);
			countsForTitle[name] += 1;
			returnCount = countsForTitle[name];
			p("New count: " + returnCount);
		} else {
			countsForTitle[name] <- returnCount;
		}
	}

	holdersForTitle[general.label] <- returnCount;

	p("Assigned title count " + returnCount +
		" to " + general.displayName +
		" for title '" + ancillaryName + "'.");

	return returnCount;
};


getAliveGeneralCount = function (general, anciKey) {
	local aliveTrack = pers.aliveTitleHolderTrack;
	local item = null;
	local ancisTable = get(aliveTrack, general.lable);

	if(ancisTable != null){
		item = get(ancisTable, anciKey);
	}
	return item;
}

loadDataFiles