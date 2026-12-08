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
    
    //check if title is ignorable
    local ignore_table = globals.pers[globals.anciIgnore];

    local ignoreMode = get()
}
