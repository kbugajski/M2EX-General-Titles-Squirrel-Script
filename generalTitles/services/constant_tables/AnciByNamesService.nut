
import "generalTitles/helper" as helper;
import "generalTitles/globals" as globals;

// table ref
let tableKey = globals.anciByNames;

//if key not found, returns null
local getItem = helper.getNullable;

//---------------------------------------------------------------------
// returns true if found
// of false if not
function isFound(anciKey: string, byNameKey: string): bool{
    local table = ::persistent[globals.PERSISTENT_ROOT][tableKey];
    // get inner table
    local anciTable: table|null = getItem(table, anciKey);
    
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