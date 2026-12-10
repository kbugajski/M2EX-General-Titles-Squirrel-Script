// DESCR TABLES
import "generalTitles/data/titles/descr_ancillary_types" as t_anciTypes; 
import "generalTitles/data/titles/descr_ancillaries_name_counts" as t_anciCounts;
import "generalTitles/data/titles/descr_ancillaries_displayName_overrides" as t_anciOverrides;
import "generalTitles/data/titles/descr_ancillaries_byNames" as t_byNames;


import "generalTitles/data/titles/descr_ancillaries_levels" as level_data; 
import "generalTitles/data/titles/descr_ancillaries_ignore" as ignore_data; 

// Persistent data keys
let PERSISTENT_ROOT = "generalTitles";
// label sequence perfix
let labelPerfix = "genTitles_seq_";

let persistentRef = {
    data = {}
};

//====================================================
// KEYNAMES OF PERSISTENT TABLE :

// variables keynames
let label_sequence = "label_sequence";
let DEFAULT_LEVEL = level_data.DEFAULT_TITLE_LEVEL;
let DEFAULT_LEVEL_KEY = "DEFAULT_LEVEL";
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
    DEFAULT_LEVEL_KEY,
    persistentRef,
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
    anciByNames,
    anciLevels,
    anciCounts,
    descr_tables = {
        [anciTypes] = t_anciTypes,
        [anciOverrides] = t_anciOverrides,
        [anciByNames] = t_byNames,
        [anciIgnore] = ignore_data.data,
        [anciLevels] = level_data.table,
        [anciCounts] = t_anciCounts,
    }
}