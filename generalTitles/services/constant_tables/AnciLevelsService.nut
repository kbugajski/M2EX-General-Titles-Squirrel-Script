import "generalTitles/helper.nut" as helper;
import "generalTitles/globals.nut" as globals;

//if key not found in table, returns null (without throwing an error)
local getItem = helper.getNullable;

// table ref
let tableKey = globals.anciLevels;
let table = globals.pers[tableKey];

// const values
let default_level = globals.pers.DEFAULT_TITLE_LEVEL;



//---------------------------------------------------------------------
// returns anci level by anciKey or 'DEFAULT_TITLE LEVEL'
function get(anciKey: string): number|null{   
    local item = getItem(table, anciKey);
    if(item == null)
        item = default_level
    
    return item;
}

//---------------------------------------------------------------------
return{
    get
}