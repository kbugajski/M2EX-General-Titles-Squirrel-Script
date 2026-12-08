import "generalTitles/string_lib.nut" as strlib;
import "generalTitles/helper.nut" as helper;
import "generalTitles/globals.nut" as globals;

let tableKey = globals.aliveTitleHolderTrack;

//if key not found, returns null
local get = helper.getNullable;


//---------------------------------------------------------------------
// get count for general, for specfic anicllary
// if not found, returns null
function get(label: string, anciKey: string): number|null{
    local item = null;
    
    // get table
    local table = globals.pers[tableKey];
    local generalTable = get(table, label);
    
    // returns null
    if(generalTable == null)
        return item;
    
    item = get(generalTable, anciKey);
    return item
}

// add title count track to general, retunrs back add count(num)
// if anicKey already existed, returns valule of key
function add(label: string, anciKey: string, num: number): number{
    // get table
    local table = globals.pers[tableKey];
    local generalTable = get(table, label);
    
    // if general table doesnt exist, init it
    if(generalTable == null){
        table[label] <- {};
        generalTable = table[label];
    }
    
    local isAnciKeyAlreadyFound = get(generalTable, anciKey);
    
    // if anci already found, return its value
    if(isAnciKeyAlreadyFound != null)
        return isAnciKeyAlreadyFound;

    // else add new anci track
    generalTable[anciKey] <- num;
    return num;

    
}

// removes all tracked counts for label
// then label entry itself
// returns true on success, false on fail
function remove(label: string): bool{
    local table = globals.pers[tableKey];
    local generalTable = get(table, label);
    
    // if general table doesnt exist, return false
    if(generalTable == null)
        return false;
    
    //delete anci counts
    generalTable.clear();
    
    //delete label
    table.$rawdelete[label];
    return true;
}