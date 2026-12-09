import "generalTitles/helper.nut" as helper;
import "generalTitles/globals.nut" as globals;

//if key not found in table, returns null (without throwing an error)
local getItem = helper.getNullable;

// table ref
let tableKey = globals.anciTypes;
let table = globals.pers[tableKey];



//---------------------------------------------------------------------
// returns true if anciType is found in table
// if not found, returns false
function isFound(anciType: string): bool{ 
    local item = getItem(table, anciType);
    // if not found, return false
    if(item == null){
        return false;
    }
    return true;
}

//---------------------------------------------------------------------
return{
    isFound
}
