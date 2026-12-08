import "generalTitles/string_lib.nut" as strlib;
import "generalTitles/helper.nut" as helper;
import "generalTitles/globals.nut" as globals;

// when general got title, get title number
// and update name count if needed 
function generalGotTitle(general: instance, anciKey: string): number{
    //check if character has label
    if(strlib.isNullOrEmpty(general.label))
        helper.setCharacterLabel(general);
    
    //check if general already held this tile
    
}
