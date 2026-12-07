// These macors (variables) are just for easy pesudo-system of titles (ancillary) levels
// I recommend to use them in table below, but it is not neccesary (you can put numbers directly inside the table)
// You can add, edit and delete them as you want, of course
local VERY_LOW_LEVEL = -3;
local LOW_LEVEL = -2;
local LESSER_LEVEL = -1;
//------------------------------
// DONT REMOVE THIS ONE THOUGH - ITS USED AS 'DEFAULT' LEVEL FOR ALL TITLES,
// THAT DOES NOT HAVE SPECFIED LEVEL IN TABLE BELOW
// (but its okay to edit its value)
local DEFAULT_TITLE_LEVEL = 0;
//----------------------------------
local UPPER_LEVEL = 1;
local HIGH_LEVEL = 2;
local VERY_HIGH_LEVEL = 3;
local HIGHEST_LEVEL = 4;

//=====================================================================================

// This table contains specfied titles (ancillaries) and thier levels
// Later, in script if general has more than one title
// Its decieded which one to 'use' by comparing each one reamaining and picking the 'highest' one

// Titles (ancillaries), that don't have defined level here (their keys aren't inside this table)
// will have 'DEFAULT_TITLE_LEVEL' value

local data = {

	//TEMPLATE:
	//["{ancillary_key}"] = {TITLE_LEVEL},

	//EXAMPLES:
	//["dearmad_holy_roman_emperor"] = HIGHEST_LEVEL,
	//["dearmad_antioch"] = UPPER_LEVEL
	["templar_grandmaster"] = HIGHEST_LEVEL,
	["hospitaller_marshal"] = HIGHEST_LEVEL,
	["hospitaller_grandmaster"] = HIGHEST_LEVEL,
}

//=====================================================================================

return {
	data = data,
	DEFAULT_TITLE_LEVEL = DEFAULT_TITLE_LEVEL
}