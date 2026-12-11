// This table contains factions (by thier key, internal name), that are ignored by faction leader counts system.
// Rebel ('slave') faction must always be ignored, because it does not have faction leader

// Value of key itself is irrelevant, as script on checks if faction key exist in table,
// so I put 'true' here
local data = {
		["slave"] = true,
}

return data;
