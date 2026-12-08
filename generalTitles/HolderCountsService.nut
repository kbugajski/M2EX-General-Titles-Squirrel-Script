import "generalTitles/string_lib.nut" as strlib;
import "generalTitles/helper.nut" as helper;
import "generalTitles/globals.nut" as globals;

let tableKey = globals.titleHolderCounts;

//if key not found, returns null
local get = helper.getNullable;


//---------------------------------------------------------------------
// get count for name, for specfic anicllary
// if not found, returns null
function get(anciKey: string, name: string): number|null{
    local item = null;
    
    // get table
    local table = globals.pers[tableKey];
    local anciTable = get(table, anicKey);
    
    // returns null
    if(anciTable == null)
        return item;
    
    // get count or null
    item = get(anciTable, name);
    return item
}

// add or increment title count for anci, for name, 
// returns number
function add(anciKey: string, name: string): number{
    // get table
    local table = globals.pers[tableKey];
    local anciTable = get(table, anciKey);
    
    // if anci table doesnt exist, init it
    if(anciTable == null){
        table[anicKey] <- {};
        anciTable = table[anicKey];
    }

    local item = get(anciTable, name);

    // if anci table doesnt exist, init it
    if(item == null){
        anciTable[name] <- 1;
        return 1;
    }
    // else add new anci track
    anciTable[name] = item + 1;
    return item + 1;
}

// Remove operation is not needed
// function remove(anicKey: string, name: string): bool{
//
// }