import "generalTitles/helper" as helper;
import "generalTitles/globals" as globals;

//if key not found in table, returns null (without throwing an error)
local getItem = helper.getNullable;

// table ref
let tableKey = globals.leaderIgnore;



//---------------------------------------------------------------------
// returns if factionKey is found in table
// if not found, returns null

function get(factionKey: string): string|null{ 
     local table =::persistent[globals.PERSISTENT_ROOT][tableKey];;
    local item = getItem(table, factionKey);
    return item;
}

//---------------------------------------------------------------------
return{
    get
}