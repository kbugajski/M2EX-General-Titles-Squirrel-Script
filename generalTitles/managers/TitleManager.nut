import "generalTitles/helper.nut" as helper;
import "generalTitles/globals.nut" as globals;

//SERVICES

//const tables
import "generalTitles/services/constant_tables/AnciByNamesService.nut" as s_anciByNames;
import "generalTitles/services/constant_tables/AnciIgnoreService.nut" as s_anciIgnore;
import "generalTitles/services/constant_tables/AnciLevelsService.nut" as s_anciLevels;
import "generalTitles/services/constant_tables/AnciOverridesService.nut" as s_anciOverrieds;
import "generalTitles/services/constant_tables/AnciTypesService.nut" as s_anciTypes;

//runtime tables
import "generalTitles/services/mutable_tables/AliveTrackService.nut" as s_aliveTrack;
import "generalTitles/services/mutable_tables/ByNameTrackService.nut" as s_byNameTrack;
import "generalTitles/services/mutable_tables/CurrentHolderService.nut" as s_holderTrack;
import "generalTitles/services/mutable_tables/DisplayedTitleService.nut" as s_displayedTitleTrack;
import "generalTitles/services/mutable_tables/HolderCountsService.nut" as s_countTrack;

//others
import "generalTitles/managers/GeneralNameManager.nut" as m_namer;

//if key not found, returns null
local getItem = helper.getNullable;

/*
    Because theres no 'AncillaryLost' event in M2EX rn,
    script keeps track of current title (ancillaries) in its own table 'currentTitleHolders', in '::persistent' ( [anciKey] = general.label),
    so when player transfers title from one general to another, script knows from whom.
    Also, if that title (ancillary) was 'displayed' (check 'displayedTitleOfGeneral' table : [general.label] = anciKey),
    script knows if to remove 'title' from previous general's firstName 
*/

// when general got anci, 
// and update name count if needed 
function generalRecivedAnci(general: any, anciKey: string){
    
    //check if its title ancillary
    local isTitle = s_anciTypes.isFound(anciKey);
    if(!isTitle)
        return;

    local ignoreMode = getItem(ignore_table, anciKey) ?? globals.NoIgnore;

    if(ignoreMode == globals.Default)
        return;
        
    //check if character has label
    local isCountable = ignoreMode == globals.NoCount ? false : true;
    
    // check if ancillary is was held ealier, and update that
    local previousHolderLabel = s_holderTrack.get(anciKey);
    
    if(previousHolderLabel != null){
        handleTitleTransferFromPerviousOwner(previousHolderLabel, anciKey, ignoreMode)
    } 

    if(strlib.isNullOrEmpty(general.label))
        helper.setCharacterLabel(general);
    
    let label = general.label;

    local countToApply: number|null = null;
    
    //update current holder track
    s_holderTrack(anciKey, label);


    if(isCountable){
        local foundInAlive: number|null = s_aliveTrack(label, anciKey); 
    }
    
    if(foundInAlive != null){
        countToApply = foundInAlive;
    }

}

// handle when recived title was actualy took from another one
function handleTitleTransferFromPerviousOwner(label: string, anciKey: string, ignoreMode: number): bool{
    local c = ::game.campaign();
    local perv_holder = c.findCharacterByLabel(previousHolderLabel);
    
    if(perv_holder == null)
        return;

    // check if it need to remove title from pervious owner name
    if(ignoreMode != globals.NoIgnore){
        local isCountable: bool = ignoreMode == globals.NoCount ? false : true;
        removeTitleFromGeneral(perv_holder, anciKey, isCountable);
    }
    
    // get reamainng titles
    local remaing_titles: array|null = getCharacterTitles(label);

    if(remaing_titles == null){
        return;
        
    }
    local newTitleToApply: string = getCharacterHighestLevelTitle(remaing_titles);

    //check if we need to apply new title to pervous holder
    local newTitleIgnoreMode = s_anciIgnore.get(newTitleToApply) ?? globals.NoIgnore;
    if(newTitleIgnoreMode == globals.Default){
        return;
    }
    local countForNewTitle: number|null = null;

    // because title is in ancillary hold, we just get count from table, we dont have to increase count
    if(newTitleIgnoreMode != globals.NoCount){
         countForNewTitle = s_countTrack.get(newTitleToApply, perv_holder.displayFirstName);
    }
    applyTitleToGeneral(perv_holder, newTitleToApply, countForNewTitle);

    return true;
}

function tmp()

// returns array of character(label)'s current titles (anciKeys)
// or null if general by label not found
function getCharacterTitles(label: string): array|null{
    local c = ::game.campaign();

    local general = c.findCharacterByLabel(label)

    //if general not found, return null
    if(general == null){
        return null;
    }

    local result: array = [];
   

    for (local i = 0; i < general.ancillaryCount; i += 1) {
		local ancillary = general.getAncillary(i);

		if (ancillary.type in t_anciTypes) {
            local ignoreMode: number|null = getItem(t_anciIgnore, anicllary.name);
            if(ingoreMode == null || ignoreMode != globals.Default)
			    result.append(ancillary.name);
		}
	}

	return result;
}


// returns title(ancillary key) of highest level from passed array of ancillaries
// or null if array was empty in first place
function getCharacterHighestLevelTitle(titles: array): string{
    let default_level: number = globals.DEFAULT_LEVEL;

    local highest_acni: string|null = null;
    local curr_anci_level: number = default_level;

    for (local i = 0; i < titles.len(); i++){
        local anciKey: string = titles[i];
        local anci_lvl = getItem(anciKey) ?? default_level;
        
        if(highest_acni == null || anci_lvl > curr_anci_level){
            highest_acni = anciKey;
        }
        
    }

    return highest_acni;
}
function applyTitleToGeneral(general: any, anciKey: string, count: number|null = null){
    local anicName: string|null = s_anciOverrieds.get(anciKey);
    if(anicName == null)
        anicName = ::vnv.ancillary(anciKey);

    m_namer.applyTitle(general, anicName);
    m_namer.applyCount(general, count);
    
    // lastName as key, not displayed name
    local lastName: string|null = general.lastName;

    if(lastName == "")
        return;

    local isLastNameRemoved = s_anciByNames.isFound(anciKey, lastName);

    if(isLastNameRemoved == false)
        return;

    local label: string = general.label;
    //save general current lastName(byName)
    s_byNameTrack.add(label, lastName);

    //set general lastname to empty string
    general.lastName = "";
}


function removeTitleFromGeneral(general: any, anciKey: string, isCountable: bool = true){
    local name: string|null = s_anciOverrieds.get(anciKey);
    if(name == null)
        name = ::vnv.ancillary(anciKey);
    
    m_namer.removeTitle(general, name);
    if(isCountable){
        m_namer.removeCount(general);
    }
    local label: string = general.label;
    
    //remove displayed titles
    s_displayedTitleTrack.remove(label);

    
    if(general.lastName != ""){
        return;
    }

    //check if byName needs to be restored
    local oldByName: string|null = s_byNameTrack(label);
    if(oldByName == null)
        return;

    general.shortName = oldByName;
}
