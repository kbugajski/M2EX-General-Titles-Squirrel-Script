enum AncillaryIgnoreModeEnum{
	None, //dont ignore (general will have title applied)
	Default, // dont apply title to general at all
	NoCount // ignore adding romanic count suffix, but still add title prefix to character name
}

//=====================================================================================

// This table contains what titles (ancillaries) should script ignore, and what type of ignore (look at Enum at top)
local data = {
	//TEMPLETE
	//["{ancillary_key}"] = AncillaryIgnoreModeEnum.EnumOption,

	//EXAMPLES
	//["dearmad_tripoli"] = AncillaryIgnoreModeEnum.Default,
	//["dearmad_templar_grandmaster"] = AncillaryIgnoreModeEnum.NoCount
	["dearmad_antioch"] = AncillaryIgnoreModeEnum.Default
}

//=====================================================================================

return
{
	data = data
}