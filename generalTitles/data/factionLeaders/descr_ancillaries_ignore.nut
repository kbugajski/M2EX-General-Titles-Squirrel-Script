
let NoIgnore = 0; // dont ignore, used as default ignore argument value in function, that applies title to general (important)
let Default = 1; // ignore, dont apply title to general at all
let	NoCount = 2; // ignore, dont add romanic count suffix, but still add title prefix to character name


//=====================================================================================

// This table contains what titles (ancillaries) should script ignore, and what type of ignore (look at varaob;es at top of this file)
local data = {
	//TEMPLATE
	//["{ancillary_key}"] = ignore_constant,

	//EXAMPLES
	//["dearmad_tripoli"] = Default,
	//["dearmad_templar_grandmaster"] = NoCount
	["templar_grandmaster"] = NoCount,
	["hospitaller_marshal"] = Default,
	["hospitaller_grandmaster"] = NoCount
}

//=====================================================================================

return {
	data,
	NoIgnore,
	Default,
	NoCount
};
