// DESCR TABLES
import "generalTitles/data/descr_ancillary_types.nut" as t_anciTypes; 
import "generalTitles/data/descr_ancillaries_name_counts.nut" as t_anciCounts;
import "generalTitles/data/descr_ancillaries_displayName_overrides.nut" as t_anciOverrides;
import "generalTitles/data/descr_ancillaries_byNames.nut" as t_byNames;


import "generalTitles/data/descr_ancillaries_levels.nut" as level_data; 
import "generalTitles/data/descr_ancillaries_ignore.nut" as ignore_data; 

// Persistent data keys
let PERSISTENT_ROOT = "generalTitles";
// label sequence perfix
let labelPerfix = "genTitles_seq_";

//====================================================
// KEYNAMES OF PERSISTENT TABLE :

// variables keynames
let label_sequence = "label_sequence";
let DEFAULT_LEVEL = level_data.DEFAULT_TITLE_LEVEL;

// keynames of mutable (runtime) tables 
let currentTitleHolders = "currentTitleHolders";
let displayedTitleOfGeneral = "displayedTitleOfGeneral";
let savedGeneralLastNames = "generalLastname"
let aliveTitleHolderTrack = "aliveTitleHolderTrack";
let titleHolderCounts = "titleHolderCounts";

// keynames of immutable (constant) tables 
let anciIgnore = "anciIgnore";
let anciTypes = "anciTypes"; 
let anciOverrides = "anciOverrides";
let anciByNames = "anciByNames"; 
let anciLevels = "anciLevels";
let anciCounts = "anciCounts";


return{
    PERSISTENT_ROOT,
    pers = ::persistent[PERSISTENT_ROOT],
    labelPerfix,
    label_sequence,
    DEFAULT_LEVEL,
    currentTitleHolders,
    displayedTitleOfGeneral,
    savedGeneralLastNames,
    aliveTitleHolderTrack,
    titleHolderCounts,
    NoIgnore = ignore_data.NoIgnore,
	Default = ignore_data.Default,
	NoCount = ignore_data.NoCount
    anciIgnore,
    anciTypes,
    anciOverrides,
    anciByNames
    anciLevels,
    descr_tables = {
        [anciTypes] = t_anciTypes,
        [anciOverrides] = t_anciOverrides,
        [anciByNames] = t_byNames,
        [anciIgnore] = ignore_data.data,
        [anciLevels] = level_data.table,
        [anciCounts] = t_anciCounts,
    }
}