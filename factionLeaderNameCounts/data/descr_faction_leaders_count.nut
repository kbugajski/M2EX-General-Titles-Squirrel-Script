// This is two-dimensional table that initalizes faction leader shortName (first name) counts on new game (campaign) start, for each faction

// Leader names must be like as keys in 'descr_names.txt' file (not as in localized form in text/names.txt)

// Note - this is a record/ history, so setting initial value to specifc name, e.g.: ["Henry"] = 4,
// will result (in-game) that characher 'Henry' of specifc faction, on becoming faction leader, would become 'Henry V'(this also applies on start of new campaign)

local data = {
		// Examples:
		// ["england"] = {
		// 	["William"] = 1,
		// 	["Rufus"] = 3,
		// },
		// ["france"] = {
		// 	["Louis"] = 18,
		// 	["Charles"] = 5,
		// },
		// ["poland"] = {
        // 	["Boleslaw"] = 4,
        // 	["Leszek"] = 2,
    	// },
	}

return {
		data = data,
	}