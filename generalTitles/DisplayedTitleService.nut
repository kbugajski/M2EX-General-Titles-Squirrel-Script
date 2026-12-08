import "generalTitles/string_lib.nut" as strlib;
import "generalTitles/helper.nut" as helper;
import "generalTitles/globals.nut" as globals;

let tableKey = globals.displayedTitleOfGeneral;

//if key not found, returns null
local get = helper.getNullable;


//---------------------------------------------------------------------
// get anci for general label
// if not found, returns null
function get(label: string): string|null{
    
    // get table
    local table = globals.pers[tableKey];
    local item: string|null = get(table, label);
    
    return item
}

// set anci as displayed for label, retunrs true on success,
// false on failure
function add(label: string, anciKey: string ): bool{
    // get table
    local table = globals.pers[tableKey];
    
    // if anci key not found, init it
    if(!(label in table)){
        table[label] <- anciKey;
        return true;
    }
    
    table[anciKey] = anciKey;
    return true;
}

// removes label from talbe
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