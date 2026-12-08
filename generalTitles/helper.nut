import "generalTitles/globals.nut" as globals;

let debugMode = true;

function setCharacterLabel(character: instance) {
	local seq: number = globals.pers.label_sequence;
	let labelPerfix = globals.labelPerfix;
	character.label = labelPerfix + "_" + seq;
	globals.pers.label_sequence = seq + 1;
}

function p(msg) {
	if(debugMode){
		print($"[GEN_TITLES_DEBUG]{msg}");
	}
}

function checkType(inst: instance, type){
	local checkedType = classof(inst);
	if(checkedType != type)
		throw $"Incorrect type passed: '{checkedType}', expected: '{type}'";
}

function getNullable(table: table, key : string): any|null{
	local item: any|null = null;
	if(key in table)
		item = table[key];
	return item;
}

return {
	p,
	getNullable,
	debugMode,
	checkType,
}