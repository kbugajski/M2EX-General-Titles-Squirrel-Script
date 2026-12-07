// enum AncillaryIgnoreModeEnum{
// 	NoIgnore, // dont ignore, used as default ignore argument value in function, that applies title to general (important)
// 	Default, // ignore, dont apply title to general at all
// 	NoCount // ignore, dont add romanic count suffix, but still add title prefix to character name
// }

//=====================================================================================

// This table contains what titles (ancillaries) should script ignore, and what type of ignore (look at Enum at top of this file)
local data = {
	//TEMPLATE
	//["{ancillary_key}"] = AncillaryIgnoreModeEnum.EnumOption,

	//EXAMPLES
	//["dearmad_tripoli"] = AncillaryIgnoreModeEnum.Default,
	//["dearmad_templar_grandmaster"] = AncillaryIgnoreModeEnum.NoCount

}

//=====================================================================================

return{
	data = data
}