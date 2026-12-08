
require("string");

local debugMode = true;

function p(msg) {
	if(debugMode){
		print($"[GEN_TITLES_DEBUG]{msg}");
	}
}

function getNullable(table: table, key : string): any|null{
	local item = null;
	if(key in table)
		item = table[key];
	return item;
}

function getRomanicNumber(num) {
	local rules = [
		["M", 1000],
		["CM", 900],
		["D", 500],
		["CD", 400],
		["C", 100],
		["XC", 90],
		["L", 50],
		["XL", 40],
		["X", 10],
		["IX", 9],
		["V", 5],
		["IV", 4],
		["I", 1]
	];
	local result = "";
	foreach(rule in rules)
	{
		local key = rule[0];
		local value = rule[1];

		while (num >= value)
		{
			result += key;
			num -= value;
		}
	}
	return result;
}


function stringChopByLeft(str, numChars) {
	if (numChars <= 0) return str;
	if (numChars >= str.len()) return "";

	return str.slice(numChars);
}



function stringChopFromRightTillChar(str, char) {
	p("StringChopHit");
	p("Str: " + str);
	if (str.len() < 1)
		return str;

	local delim = 0;
	for (local i = str.len() - 1; i >= 0; i--){
		if(str[i] == char){
			delim = i;
			break;
		}
	}

	p("Delim: " + delim)
	if(delim == 0)
		return str;

	local stri = str.slice(0, delim);
	p("New str:'" + stri + "'.");
	return stri;
}

return {
	p = p,
	getNullable = getNullable,
	debugMode = debugMode,
	stringChopByLeft = stringChopByLeft,
	getRomanicNumber = getRomanicNumber,
	stringChopFromRightTillChar = stringChopFromRightTillChar
}