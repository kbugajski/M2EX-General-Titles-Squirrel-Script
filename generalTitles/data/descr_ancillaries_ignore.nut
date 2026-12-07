enum AncillaryIgnoreModeEnum {
	NoIgnore = 0, // dont ignore, used as default ignore argument value in function, that applies title to general (important)
	Default = 1, // ignore, dont apply title to general at all
	NoCount = 2 // ignore, dont add romanic count suffix, but still add title prefix to character name
}

//=====================================================================================

// This table contains what titles (ancillaries) should script ignore, and what type of ignore (look at Enum at top of this file)
local data = {
	//TEMPLATE
	//["{ancillary_key}"] = AncillaryIgnoreModeEnum.EnumOption,

	//EXAMPLES
	//["dearmad_tripoli"] = AncillaryIgnoreModeEnum.Default,
	//["dearmad_templar_grandmaster"] = AncillaryIgnoreModeEnum.NoCount
	["templar_grandmaster"] = AncillaryIgnoreModeEnum.NoCount,
	["hospitaller_marshal"] = AncillaryIgnoreModeEnum.Default,
	["hospitaller_grandmaster"] = AncillaryIgnoreModeEnum.NoCount
}

//=====================================================================================

return{
	data = data
}