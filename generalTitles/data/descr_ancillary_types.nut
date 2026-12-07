
//This table describes which ancillary type script should 'treat' as a title
//Value of each key (ancillary type) is irrelevent, so I used '1' as value for each
//as script only checks if such key exists
//if not key not found, script would ignotr ancillary with such type
local data = {
	//TEMPLATE:
	//["{anicillary_type}"] = 1

	//EXAMPLES:
	//["dearmad_her"] = 1,
	["special_title"] = 1,
	["dearmad_her"] = 1,
	["Heraldry"] = 1
}


//============================================================

return{
	data = data
}