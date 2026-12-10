import "generalTitles/globals" as globals;

let debugMode = true;

function setCharacterLabel(character: any) {
	local sequence = globals.label_sequence;
	local seq: number = ::persistent[globals.PERSISTENT_ROOT][sequence];
	let labelPerfix = globals.labelPerfix;
	character.label = labelPerfix + "_" + seq;
	::persistent[globals.PERSISTENT_ROOT][sequence] = seq + 1;
}

function p(msg) {
	if(debugMode){
		print($"[GEN_TITLES_DEBUG]{msg}");
	}
}



function getNullable(table: any, key : string): any|null{
	local item: any|null = null;
	if(key in table)
		item = table[key];
	return item;
}

return {
	setCharacterLabel,
	p,
	getNullable,
	debugMode,
}