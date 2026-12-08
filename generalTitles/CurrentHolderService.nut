import "generalTitles/string_lib.nut" as strlib;
import "generalTitles/helper.nut" as helper;
import "generalTitles/globals.nut" as globals;

let tableKey = globals.currentTitleHolders;

//if key not found, returns null
local get = helper.getNullable;


//---------------------------------------------------------------------
// get label for specfic ancillary
// if not found, returns null
function get(anciKey: string): string|null{
    
    // get table
    local table = globals.pers[tableKey];
    local item: string|null = get(table, label);
    
    return item
}

// add holder label to anci, retunrs true on success,
// false on failure
function add(anciKey: string, label: string): bool{
    // get table
    local table = globals.pers[tableKey];
    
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
    local table = globals.pers[tableKey];
    local item = get(table, anciKey);
    
    // if general table doesnt exist, return false
    if(item == null)
        return false;

    table.$rawdelete[anciKey];
    return true;
}