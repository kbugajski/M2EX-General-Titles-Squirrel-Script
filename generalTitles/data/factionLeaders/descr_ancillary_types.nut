
// This table describes which ancillary type script should 'treat' as a title
// Value of each key (ancillary type) is irrelevent, so I used 'true' as value for each
// as script only checks if such key exists
// if not key not found, script would ignore ancillary with such type

local data = {
	//TEMPLATE:
	//["{anicillary_type}"] = true

	//EXAMPLES:
	//["dearmad_her"] = true,
	["special_title"] = true,
	["dearmad_her"] = true,
	["Heraldry"] = true
}

//============================================================

return data;
