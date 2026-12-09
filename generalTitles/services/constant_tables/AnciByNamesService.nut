
import "generalTitles/helper.nut" as helper;
import "generalTitles/globals.nut" as globals;

// table ref
let tableKey = globals.anciByNames;
local table = globals.pers[tableKey];;

//if key not found, returns null
local getItem = helper.getNullable;

//---------------------------------------------------------------------
// returns true if found
// of false if not
function isFound(anciKey: string, byNameKey: string): bool{
    // get inner table
    local anciTable: table = getItem(table, anciKey);
    
    if(anciTable == null)
        return false;

    if(byNameKey in anciTable)
        return true;
    else
        return false;
}

//----------------------------------------------------------------------

return{
    isFound
}