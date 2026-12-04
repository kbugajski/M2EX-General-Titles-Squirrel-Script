
local helpers = require("generalTitles/helpers/helper");
local debugMode = helpers.debugMode;
local p = helpers.p;
local stringChopByLeft = helpers.stringChopByLeft;
local getRomanicNumber = helpers.getRomanicNumber;
local stringChopFromRightTillChar = helpers.stringChopFromRightTillChar;


//--------------------------------------------------------
//DECLARATIONS

// type of title ancilarries
local anci_type = "dearmad_her";

local checkIfAnciIsTransfered;
local scriptInit;
local addAnciToCurrentHolders;
local setAndGetLabelForGeneral;
local getCharacterAncillaries;
local removeTitleFromGeneral;
local getCharacterAnciTypeCount;
local appendAndGetCount;

//--------------------------------------------------------
//SCRIPT INIT
::events.on("newGameLoaded", function() {
	scriptInit();
})

//--------------------------------------------------------
//MAIN EVENT SCRIPT
::events.on("AcquiredAncillary", function(event) {
	p("AqcuiredAncillary event hit.");

	//--------------------------------------------------
	//CHECKS

	//check if character is general
	if (!(::game.evaluateCondition("IsGeneral"))) {
		p("Character is not a general.");
		return;
	}

	// check if character is not leader or heir
	local general = event.characterRecord;
	if (general.isHeir() || general.isLeader()) {
		p("General is faction leader or heir.");
		return;
	}

	//OPTIONAL FEAUTRE
	//check if ancilary is not it 'data/anci_ignore.nut'
	//TODO


	//check if acquired ancillary it of a type that we care (a title)
	local anci = ::vnv.ancillary(event.acquiredAncillary);
	if(anci.type != anci_type){
		p("Acquired ancillary is not of type '" + anci_type + "'.");
		return;
	}

	//check if character has already (count > 1) ancillary of title type
	local ancillaries = getCharacterAncillaries(general);
 	if(getCharacterAnciTypeCount(general, anci_type) > 1){
		p("General already has '" + anci_type +"' type ancilarry.");
		return;
	}

	//All checks passed - character WILL get title
	//------------------------------------------------

	//also remove title from previous holder if any
	//add holder of title to current title holders
	addAnciToCurrentHolders(anci.name, general);

	//get name count on title holder
	//also check if general already held this title
	local count = appendAndGetCount(general, anci.name);

	//get romainc num
	local romanCount = getRomanicNumber(count);

	p("General '" + general.displayName + "' is now holder of title '" + anci.displayName);
	//add title to general's short name


	p("Anic vnn name: " + anci.displayName + ",Anci display name: " + anci.displayName);
	local anciDisplayName = ancivnv.displayName;
	general.shortName = anciDisplayName + " " + general.shortName + " " + romanCount;
	p("Title added to general's short name. New short name: " + general.shortName);

})


//--------------------------------------------------------
//event to remove title from general when he becomes faction leader or heir
::events.on("BecomesFactionLeader", function(event) {
	p("BecomesFactionLeader event hit.");
	local general = event.characterRecord;

	if(general == null){
		p("General is null. Returning.");
		return;
	}

	//check if general has title
	if (!(general.hasAncillaryType(anci_type))) {
		p("General has not '" + anci_type + "' type ancillary. Returning.");
		return;
	}

	local generalLabel = setAndGetLabelForGeneral(general);
	//check if general has title
	local currentHolders = ::persistent.genTitles.currentTitleHolders;
	foreach (anci, holderLabel in currentHolders) {
		if(holderLabel == generalLabel){
			p("General is current holder of title: " + anci);
			removeTitleFromGeneral(generalLabel, anci);
			currentHolders.remove(anci);
		}
	}
})

//--------------------------------------------------------
//event to remove title from general when he becomes heir
::events.on("BecomesFactionHeir", function(event) {
	p("BecomesFactionHeir event hit.");
	local general = event.characterRecord;

	if(general == null){
		p("General is null. Returning.");
		return;
	}

	//check if general has title
	if (!(general.hasAncillaryType(anci_type))) {
		p("General has not '" + anci_type + "' type ancillary. Returning.");
		return;
	}

	local generalLabel = setAndGetLabelForGeneral(general);
	//check if general has title
	local currentHolders = ::persistent.genTitles.currentTitleHolders;
	foreach (anci, holderLabel in currentHolders) {
		if(holderLabel == generalLabel){
			p("General is current holder of title: " + anci);
			removeTitleFromGeneral(generalLabel, anci);
			currentHolders.remove(anci);
		}
	}
})


//--------------------------------------------------------
//FUNCTIONS DEFNITIONS

scriptInit = function() {
	p("Script init start.");
	if (("genTitles" in ::persistent)) {
		p("genTitles already in persistent. Skipping.");
		return;
	}

	::persistent.genTitles <- {};

	//init persistent tables
	::persistent.genTitles = {
		//to keep track of current title holders
		currentTitleHolders = {},

		//to keep track of title holders name counts
		titleHolderCounts = {},

		//to keep track of alive title holders
		aliveTitleHolderTrack = {},
	}
	p("Script init end.");
}



addAnciToCurrentHolders = function(anci, general) {

	local currentHolders = ::persistent.genTitles.currentTitleHolders;
	if (anci in currentHolders) {
		p("Ancillary is already in current title holders. Transferring to new holder.");
		p("Removing title from previous holder: " + currentHolders[anci]);
		removeTitleFromGeneral(currentHolders[anci], anci);
		currentHolders[anci] = general;
	}
	else {
		//add new anci with current title holder
		p("Ancillary is not in current title holders. Adding to current title holders.");
		currentHolders[anci] <- general;
	}


}



removeTitleFromGeneral = function(general, anci) {
	p("Removing title from general " + general.displayName);


	if(general == null){
		p("General is null, Skipping.");
		return;
	}

	//check if general is dead, if yes => skip
	if (general.isAlive == false) {
		p("General '" + general.displayName + "' is dead. Skipping.");
		return;
	}

	//check if general is faction leader or heir, if yes => skip
	//assuming that if general becomes faction leader or heir, the title is removed from his name already
	if(general.status == 1 || general.status == 2){
		p("General '" + general.displayName + "' is faction leader or heir. Skipping.");
		return;
	}

	p("Removing title from general: " + general.shortName);
	local anicDisplayName = ::vnv.ancillary(anci).displayName;

	//remove title from general's short name
	local shortName = general.shortName;
	general.shortName = stringChopByLeft(shortName, anicDisplayName.len() + 1); // +1 for space
	general.shortName = stringChopFromRightTillChar(general.shortName, ' ');
	p("Title removed from general's short name. New short name: " + general.shortName);

	//check if general has more ancillaries of title type, if no => skip
	local ancillaries = getCharacterAncillaries(general);
	if(ancillaries.len() < 1){
		p("General has no more ancillaries of title type. Skipping.");
		return;
	}

	//add first ancillary of title type to general's name
	local firstAnci = ancillaries[0];
	local firstAnciDisplayName = ::vnv.ancillary(firstAnci);
	local count = appendAndGetCount(general, anci.name);
	local romanCount = getRomanicNumber(count);
	p("General '" + general.displayName + "' is now holder of title '" + anci.displayName);

	general.shortName = firstAnciDisplayName.displayName + " " + general.shortName + " " + romanCount;
	p("Title added to general's short name. New short name: " + general.shortName);
}


getCharacterAncillaries = function(general) {
	local ancillaries = [];
	local anicCount = general.ancillaryCount;
	p("General has " + anicCount + " ancillaries.");

	for(local i = 0; i < anicCount; i += 1) {
		local anci = general.getAncillary(i);
		if(anci.type != anci_type){
			p("Ancillary " + anci.displayName + " is not of type '" + anci_type + "'. Skipping.");
			continue;
		}
		ancillaries.append(anci.name);
	}
	return ancillaries;
}


getCharacterAnciTypeCount = function(general, anciType) {
	local count = 0;
	local anicCount = general.ancillaryCount;

	for(local i = 0; i < anicCount; i += 1) {
		local anci = general.getAncillary(i);
		if(anci.type == anciType){
			count += 1;
		}
	}
	return count;
}

appendAndGetCount = function(general, anci) {
	local record = ::persistent.genTitles.aliveTitleHolderTrack;
	local counts = ::persistent.genTitles.titleHolderCounts;
	//-------------------------------------
	//check if general is already in record
	local generalToLookUp = null;
	local generalIsAlive = false;


	if (!(anci in record)) {
		p("Ancillary is not in aliveTitleHolderTrack. Adding to aliveTitleHolderTrack.");
		record[anci] <- {};
		record[anci][general] <- 1;
		generalToLookUp = general;
	}
	else{
		//go through the record and check if general is already in it
		//also remove dead generals from the record
		foreach (holder, val in record[anci]) {
			p("Holder: " + holder);
			if (holder == general) {
				p("General is already in aliveTitleHolderTrack for ancillary: " + anci);
				generalToLookUp = holder;
				generalIsAlive = true;
			}
			else{
				if(holder.isAlive == false){
					p("General " + holder.displayName + " is dead. Removing from aliveTitleHolderTrack for ancillary: " + anci);
					record[anci].remove(holder);
				}
			}
		}


		//if general is alive and found in record history, dont increment count and return curren one
		if(generalIsAlive){
			return record[anci][generalToLookUp];
		}
		else{
			record[anci][general] <- 0;
			generalToLookUp = general;
		}
	}

	//-------------------------------------
	//get count of alive generals for this ancillary
	local toReturnCount = 0;
	if(!(anci in counts)){
		p("Ancillary is not in titleHolderCounts. Adding to titleHolderCounts.");
		counts[anci] <- {};
	}

 	if(!(generalToLookUp.shortName in counts[anci])){
		p("General is not in titleHolderCounts for ancillary: " + anci + ". Adding to titleHolderCounts.");
		counts[anci][generalToLookUp.shortName] <- 1;
		record[anci][generalToLookUp] = 1;
		toReturnCount = 1;
	}
	else{
		p("General is already in titleHolderCounts for ancillary: " + anci + ". Incrementing count.");
		counts[anci][generalToLookUp.shortName] += 1;
		toReturnCount = counts[anci][generalToLookUp.shortName];
		record[anci][generalToLookUp] = toReturnCount;
	}
	return toReturnCount;
}