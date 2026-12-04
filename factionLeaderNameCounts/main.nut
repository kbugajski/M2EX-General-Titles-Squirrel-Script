/*
	FACTION LEADERS NAME COUNERS SQUIRREL SCRIPT by bugaj, 10.11.2026
	version: 0.1.0 (idk about versioning semantics)

	Tested on REX/M2EX HD Hotfix #1 (06.11.2026) version
	Should also work on REX, but won't guarantee

	This is simple SQR script will make your faction leader characters have romanic number after their first name (name counters).
	Script tracks and updates counts as your genrals would become next faction leaders throughout your campaign.

	You can also define name count history data for each specifc name and faction in 'data/descr_faction_leaders_count.nut' file,

	And you can also define factions that should be ignored by this system in 'data/descr_faction_leaders_ignore.nut' file.
*/


//declarations

local debug;
local log;
local appendAndGetCount;
local updateLeaderFirstNameAndCounter;
local arabicToRomanNumber;
local checkIfFactionIsValid;
local scriptInit;


// Used inside for log() func down below (scroll down to HELPERS section)
// for enabling/disabling logging into system_log.txt
// sYstem_log.txt lines will be prefixed with '[FAC_COUNT_DEBUG]' for easier searching
// Note: setting this to false will stop logging any info regarding this script
debug = true;


// --------------------------------------------------------------
// EVENT TRIGGERS FOR UPDATING FACTION LEADER NAME COUNTERS
// --------------------------------------------------------------

// //1) NEW CAMPAIGN START EVENT TRIGGER FOR INITIALIZING FACTION LEADER NAME COUNTERS IN PERSISTENT TABLE
::events.on("newGameLoaded", function() {

	log("newGameLoaded event triggered");
	local factionCount = ::game.factionCount();
	log("FactionCount: " + factionCount);

	for(local i = 0; i < factionCount; i++) {
		local faction = ::game.faction(i);
		log("Faction name: " + faction.name);


		local factionLeader = faction.leader;
		log("Faction leader shortName: " + factionLeader.shortName);
		log("Faction leader displayFirstName: " + factionLeader.displayFirstName);


		updateLeaderFirstNameAndCounter(faction, factionLeader);
	}

	log("End of newGameLoaded event trigger func");
})


// 2) ONGOING CAMPAIGN TRIGGER FOR UPDATING FACTION LEADER NAME COUNTERS WHEN ANOTHER CHARACTER BECOMES LEADER
::events.on("BecomesFactionLeader", function(event) {

	log("BecomesFactionLeader event triggered");

	if(event.faction == null) {
		//log("event.faction is null. Means its initial event at start of campaign. Exiting func.");
		return;
	}
	log("Event data: " + event);
	log("Event faction: " + event.faction);
	log("Event faction: " + event["faction"]);

	local faction = event.faction;

	log("Faction name: " + faction.name);

	local factionLeader = faction.leader;


	log("Faction leader shortName: " + factionLeader.shortName);
	log("Faction leader displayFirstName: " + factionLeader.displayFirstName);



	updateLeaderFirstNameAndCounter(faction, factionLeader);
})


// --------------------------------------------------------------
// ACTUAL FACTION LEADER COUNT UPDATE LOGIC
// --------------------------------------------------------------

updateLeaderFirstNameAndCounter = function (faction, factionLeader) {
	log("Updating faction leader first name func called");

	if("factionLeaderCounts" in ::persistent == false) {
		log("::persistent.factionLeaderCounts is null. Initializing it.");
		scriptInit();
	}
	log("::persistent.factionLeaderCounts is not null. Continuing func.");

	if (faction == null) {
		log("faction is null. Exiting func.");
		return;
	}

	if(checkIfFactionIsValid(faction) == false) {
			log("Faction is not valid for faction leader counts. Skipping to next faction.");
			return;
	}

	if (factionLeader == null) {
		log("factionLeader is null. Exiting func.")
		return;
	}

	local factionName = faction.name;
	local factionLeaderShortName = factionLeader.shortName;
	local factionLeaderDisplayFirstName = factionLeader.displayFirstName;

	log("Faction name: " + factionName);
	log("Leader shortName (writeable): " + factionLeaderShortName);
	log("Leader displayFirstName (readOnly): " + factionLeaderDisplayFirstName);


	local newNameCount = appendAndGetCount(factionName, factionLeaderShortName);
	log("New name count: " + newNameCount);


	local romanicNumeral = arabicToRomanNumber(newNameCount);
	local newShortName = factionLeaderDisplayFirstName + " " + romanicNumeral;
	log("New short name:" + newShortName);

	factionLeader.shortName = newShortName;

	log("End of updating faction leader shortName and name count (countsRecord.data) func");
}




// --------------------------------------------------------------
// HELPERS
// --------------------------------------------------------------

// log() function for logging messages into system_log.txt file
log = function(msg) {
	if (debug)
		print("[FAC_COUNT_DEBUG]" + msg);
}


// Function to convert arabic number to roman numeral
arabicToRomanNumber = function(num) {
	local rules = [
		["M", 1000],
		["CM", 900],
		["D", 500],
		["CD", 400],
		["C", 100],
		["XC", 90],
		["L", 50],
		["XL", 40],
		["X", 10],
		["IX", 9],
		["V", 5],
		["IV", 4],
		["I", 1]
	];
	local result = "";
	foreach(rule in rules)
	{
		local key = rule[0];
		local value = rule[1];

		while (num >= value)
		{
			result += key;
			num -= value;
		}
	}
	return result;
}


// scriptInit() function for initializing persistent tables for faction leader counts and ignored factions
scriptInit = function() {
    log("scriptInit func called");

    local countsRecord = require("factionLeaderNameCounts/data/descr_faction_leaders_count");
    local ignoreRecord = require("factionLeaderNameCounts/data/descr_faction_leaders_ignore");


    local countsCopy = {};
    foreach (faction, namesTable in countsRecord.data) {
        countsCopy[faction] <- clone namesTable;
    }

    local ignoreCopy = clone ignoreRecord.data;


    ::persistent.factionLeaderCounts <- countsCopy;
    ::persistent.factionLeaderIgnore <- ignoreCopy;

    log("End of scriptInit func");
}


// Function to append and get the count of faction leader names
appendAndGetCount = function(factionName, leaderShortName) {
	log("AppendAndGetCount func called");

	if (factionName == null || leaderShortName == null) {
		log("factionName or leaderShortName is null. Exiting func.");
		return;
	}


	local counts = ::persistent.factionLeaderCounts;
	if (factionName in counts == false) {
		log("::persistent.factionLeaderCounts[factionName] is null. Initializing it.");
		::persistent.factionLeaderCounts[factionName] <- {};
	}

	if (leaderShortName in counts[factionName] == false) {
		log("::persistent.factionLeaderCounts[factionName][leaderShortName] is null. Initializing it to 0.");
		::persistent.factionLeaderCounts[factionName][leaderShortName] <- 0;
	}
	local currentCount = ::persistent.factionLeaderCounts[factionName][leaderShortName];
	log ("Current count for " + leaderShortName + " in faction " + factionName + ": " + currentCount);
	currentCount = currentCount + 1;
	::persistent.factionLeaderCounts[factionName][leaderShortName] = currentCount;
	log("New count for " + leaderShortName + " in faction " + factionName + ": " + currentCount);

	//check
	log("Check persitent value: " + ::persistent.factionLeaderCounts[factionName][leaderShortName]);
	return currentCount;
}


// Function to check if a faction is valid for updating leader name counts
checkIfFactionIsValid = function (faction) {
	log("checkIfFaction func called. Faction name: " + faction.name);

	//faction.status == 0 means faction is alve and playable in campaign, faction.status != 0 means faction is dead or not playable in campaign
	if (faction.status != 0 ){
		log("faction.status is not 0. Returning false.");
		return false;
	}

	if(faction.name in ::persistent.factionLeaderIgnore) {
		log("faction.name is in ::persistent.factionLeaderIgnore. Returning false.");
		return false;
	}

	log("Faction is valid. Returning true.");
	return true;
}

