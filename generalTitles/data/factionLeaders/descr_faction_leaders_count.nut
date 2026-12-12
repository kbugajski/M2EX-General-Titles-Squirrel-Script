// This is two-dimensional table that initalizes faction leader shortName (first name) counts on new game (campaign) start, for each faction

// IMPORTANT:
// LEADER FIRST NAMES MUST BE LIKE DISPLAYED IN GAME ('data\text\name.txt' FILE), NOT LIKE NAME KEY ENTRIES ('data\descr_names.txt' FILE)

// Note - this is a record/ history, so setting initial value to specifc name, e.g.: ["Henry"] = 4,
// will result (in-game) that characher 'Henry' of specifc faction, on becoming faction leader, would become 'Henry V'(this also applies on start of new campaign)

local data = {
		//

		// EXAPMPLES:
		// ["england"] = {
		// 		["William"] = 1,
		// 		["Rufus"] = 3,
		// },
		// ["france"] = {
		// 		["Louis"] = 18,
		// 		["Charles"] = 5,
		// },
		// ["poland"] = {
        // 		["Bolesław"] = 4,
        // 		["Leszek"] = 2,
    	// },
		["jerusalem"] = {
			["Baldwin"] = 3,
			["Almaric"] = 1,
			["Godfrey"] = 1
		},
		["antioch"] = {
			["Bohemond"] = 2,
			["Raymond"] = 1
		}
	}

return data;