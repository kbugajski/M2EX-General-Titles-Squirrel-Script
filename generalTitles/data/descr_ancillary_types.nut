
// This table describes which ancillary type script should 'treat' as a title
// Value of each key (ancillary type) is irrelevent, so I used 'null' as value for each
// as script only checks if such key exists
// if not key not found, script would ignore ancillary with such type

local data = {
	//TEMPLATE:
	//["{anicillary_type}"] = null

	//EXAMPLES:
	//["dearmad_her"] = null,
	["special_title"] = null,
	["dearmad_her"] = null,
	["Heraldry"] = null
}

//============================================================

return{
	data = data
}