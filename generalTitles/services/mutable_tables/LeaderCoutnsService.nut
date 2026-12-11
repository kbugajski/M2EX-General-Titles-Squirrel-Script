import "generalTitles/helper" as helper;
import "generalTitles/globals" as globals;

//if key not found in table, returns null (without throwing an error)
local getItem = helper.getNullable;

// table ref
let tableKey = globals.factionLeaderCounts;

//---------------------------------------------------------------------
// get count for name, for specfic factionKey
// if not found, returns null
function get(factionKey: string, name: string): number|null{
    local table = ::persistent[globals.PERSISTENT_ROOT][tableKey];
    local item = null;
   
    // get inner table
    local factionKeyTable = getItem(table, factionKey);
    
    if(factionKeyTable == null)
        return item;
    
    // get count or null
    item = getItem(factionKeyTable, name);
    return item
}

// add or increment count for faction leader, for name, 
// returns number
function add(factionKey: string, name: string): number{
    local table = ::persistent[globals.PERSISTENT_ROOT][tableKey];
    // get inner table
    local factionKeyTable = getItem(table, factionKey);
    
    // if faction table doesnt exist, init it
    if(factionKeyTable == null){
        table[factionKey] <- {};
        factionKeyTable = table[factionKey];
    }

    local item = getItem(factionKeyTable, name);

    // if faction table doesnt exist, init it
    if(item == null){
        factionKeyTable[name] <- 1;
        return 1;
    }
    // else add new anci track
    factionKeyTable[name] = item + 1;
    return item + 1;
}

// Remove operation is not needed
// function remove(factionKey: string, name: string): bool{
//
// }

return {
    get,
    add
}