

// check 'data/titles/descr_ancillaries_ignore.nut' file for use of this 
let IgnoreMode = {
    
    
    NoIgnore = 0, // Dont ignore, title is applied anyway 
                  // this is just for comparissions, you dont need to set every ancillary in table to make it 'title=albe', its made by ancillary type

    Default = 1,  // default ignore, title will not be display by script
    NoCount = 2   // count ignroe, title will be displayed, but without romaic count
}

// ==================================================================================

// This enum (table actually) is used as global setting for script if to hide generals byName (lastname),
// when he gets displayed title (regardless of 'data/titles/descr_ancillaries_ignore.nut' table)
// actual setting for script for this is in'scriptInit()' function, in 'script.nut' file
let LastNameHide = {
    None = 0, // self-explenatory
    Always = 1, // On getting displayed title, all generals will have their lastName (byName) hidden 
    CharLimit = 2 // // ByName charcater limit - hides byName (lastName) if general whole displayed name (with title) length exceeds number set in 'scriptInit()'

}

return {
    IgnoreMode,
    LastNameHide
}