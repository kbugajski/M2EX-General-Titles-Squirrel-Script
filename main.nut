// The base script world's entry point. The HD UI loads from here again once it is rebuilt on
// daRg; until then this only stands up mod scripts.

local state = { mods = false }

// Requires every .nut under script/modules, once, on the first campaign map or battle frame -
// whichever comes first - so a mod script can read game state when it is required.
local function loadMods() {
    if (state.mods) return
    state.mods = true
    try {
        foreach (name in ::scripting.listModules("modules")) {
            try {
                require(name)
                println("script: mod loaded [" + name + "]")
            }
            catch (e) {
                println("script: MOD FAILED [" + name + "] " + e)
            }
        }
    }
    catch (e) {
        println("script: mod scan unavailable - " + e)
    }
}

function p(msg: string) {
    print($"[TEST]{msg}");
}


::events.on("Birth", function(event) {
    local faction: any = event.faction; 
    local c = ::game.campaign();
    if(!(c.isPlayerFaction(faction.id)))
        return;
    p("Birth event hit.");
    local child: instance = event.characterRecord;
    p($"Child: '{child.displayName}'"); 
    local father: instance = child.parent;
    p($"Father: '{father.displayName}', is leader: {father.isLeader()}, is heir: {father.isHeir()}")
})

::events.on("CharacterBecomesAFather", function(event) {
    local faction: any = event.faction; 
    local c = ::game.campaign();
    if(!(c.isPlayerFaction(faction.id)))
        return;
    p("CharacterBecomesAFather event hit.");
    local general: instance = event.characterRecord;
    p($"General: '{general.displayName}'"); 
    p($"General num of kids: '{general.childCount}'"); 
})

::events.on("CharacterMarries", function(event) {
    local faction: any = event.faction; 
    local c = ::game.campaign();
    if(!(c.isPlayerFaction(faction.id)))
        return;
    p("CharacterMarries event hit.");
    local general: instance = event.characterRecord;
    local spouse: instance = general.spouse;
    p($"General: '{general.displayName}'"); 
    p($"Spouse: '{spouse.displayName}'"); 
})

::events.on("CharacterMarriesPrincess", function(event) {
    local faction: any = event.faction; 
    local c = ::game.campaign();
    if(!(c.isPlayerFaction(faction.id)))
        return;
    p("CharacterMarries event hit.");
    local general: instance = event.characterRecord;
    local spouse: instance = general.spouse;
    p($"General: '{general.displayName}'"); 
    p($"Spouse: '{spouse.displayName}'"); 
})

require("generalTitles/script");
//loadMods()
::events.on("campaignMapLoaded", @(...) loadMods())
::events.on("battleTick", @(...) loadMods())
