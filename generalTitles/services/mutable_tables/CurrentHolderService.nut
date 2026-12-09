import "generalTitles/helper.nut" as helper;
import "generalTitles/globals.nut" as globals;

//if key not found in table, returns null (without throwing an error)
local getItem = helper.getNullable;

// table ref
let tableKey = globals.currentTitleHolders;
local table = globals.pers[tableKey];

//---------------------------------------------------------------------
// get label for specfic ancillary
// if not found, returns null
function get(anciKey: string): string|null{ 
    local item: string|null = getItem(table, label);
    return item
}

// add holder label to anci, retunrs true on success,
// false on failure
function add(anciKey: string, label: string): bool{    
    // if anci key not found, init it
    if(!(anciKey in table)){
        table[anciKey] <- label;
        return true;
    }
    
    table[anciKey] = label;
    return true;
}

// removes all tracked counts for label
// then label entry itself
// returns true on success, false on fail
function remove(anciKey: string): bool{
    // if general table doesnt exist, return false
    if(item == null)
        return false;

    table.$rawdelete[anciKey];
    return true;
}

return {
    add,
    get,
    remove
}