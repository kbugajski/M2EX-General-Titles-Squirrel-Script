import "generalTitles/helper.nut" as helper;
import "generalTitles/globals.nut" as globals;

//if key not found in table, returns null (without throwing an error)
local getItem = helper.getNullable;

// table ref
let tableKey = globals.displayedTitleOfGeneral;
local table = globals.pers[tableKey];



//---------------------------------------------------------------------
// get anci for general label
// if not found, returns null
function get(label: string): string|null{
      
    local item: string|null = getItem(table, label);
    
    return item
}

// set anci as displayed for label, retunrs true on success,
// false on failure
function add(label: string, anciKey: string ): bool{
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
    local item = getItem(table, label);
    // if general table doesnt exist, return false
    if(item == null)
        return false;

    table.$rawdelete[label];
    return true;
}

return {
    add,
    get,
    remove
}