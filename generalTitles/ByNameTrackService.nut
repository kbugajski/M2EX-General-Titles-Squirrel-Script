import "generalTitles/string_lib.nut" as strlib;
import "generalTitles/helper.nut" as helper;
import "generalTitles/globals.nut" as globals;

let tableKey = globals.savedGeneralLastNames;

//if key not found, returns null
local get = helper.getNullable;


//---------------------------------------------------------------------
// get surname for label
// if not found, returns null
function get(label: string): string|null{
    
    // get table
    local table = globals.pers[tableKey];
    local item: string|null = get(table, label);
    
    return item;
}

// set lastname key for label, retunrs true on success,
// false on failure
function add(label: string, nameKey: string): bool{
    // get table
    local table = globals.pers[tableKey];
    
    // if label not found, init it
    if(!(label in table)){
        table[label] <- nameKey;
        return true;
    }
    
    table[nameKey] = nameKey;
    return true;
}

// removes label from table
// returns true on success, false on fail
function remove(label: string): bool{
    local table = globals.pers[tableKey];
    local item = get(table, label);
    
    // if general table doesnt exist, return false
    if(item == null)
        return false;

    table.$rawdelete[label];
    return true;
}