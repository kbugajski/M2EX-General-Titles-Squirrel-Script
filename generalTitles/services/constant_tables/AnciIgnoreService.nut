import "generalTitles/helper.nut" as helper;
import "generalTitles/globals.nut" as globals;

let tableKey = globals.anciIgnore;

//if key not found, returns null
local getItem = helper.getNullable;

// table ref
local table = globals.pers[tableKey];;


//---------------------------------------------------------------------
// returns anciIgnore number (check Ignore modes' values in 'globals.nut') for anci keys
// or null if not found
function get(anciKey: string): number|null{
    local item = getItem(table, anciKey);
    return item;
}

//----------------------------------------------------------------------

return{
    get
}
