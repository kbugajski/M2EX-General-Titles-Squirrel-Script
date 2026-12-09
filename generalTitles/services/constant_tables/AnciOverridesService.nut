import "generalTitles/helper.nut" as helper;
import "generalTitles/globals.nut" as globals;

//if key not found in table, returns null (without throwing an error)
local getItem = helper.getNullable;

// table ref
let tableKey = globals.anciOverrides;
let table = globals.pers[tableKey];



//---------------------------------------------------------------------
// returns override name if anciKey is found in table
// if not found, returns null
function get(anciKey: string): string|null{ 
    local item = getItem(table, anciKey);
    return item;
}

//---------------------------------------------------------------------
return{
    get
}