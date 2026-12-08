import "generalTitles/string_lib.nut" as strlib;
import "generalTitles/helper.nut" as helper;
import "generalTitles/globals.nut" as globals;


local get = helper.getNullable;

// when general got title, get title number
// and update name count if needed 
function generalRecivedTile(general: instance, anciKey: string): number{
    //check if character has label
    if(strlib.isNullOrEmpty(general.label))
        helper.setCharacterLabel(general);
    
    let label = general.label;
    //check if title is ignorable
    local ignore_table = globals.pers[globals.anciIgnore];

    local ignoreMode = get(ignore_table, anciKey) ?? globals.NoIgnore;

    if(ignoreMode == globals.Default){
        return;
    }

    local isCountable = ignoreMode == globals.NoCount ? true : false

    local pervHolder_table= globals.pers[globals.currentTitleHolders];
    // check if ancillary is was held if yes removeheld by some
    local previousHolderLabel = get(pervHolder_table, label);
    
    if(previousHolderLabel != null){
        //check if is alive
        local c = ::game.campaign();
        local perv_holder = c.findCharacterByLabel(previousHolderLabel);
        if()
    } 
}


function getCharacterHighestLevelTitle
