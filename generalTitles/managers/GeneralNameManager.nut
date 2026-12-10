import "generalTitles/string_lib" as strlib;

function removeTitle(name: string, title: string): string{
    let numOfChars: number = title.len();
    let newName = strlib.chopFromLeft(name, numOfChars);
    return newName;
}

function applyTitle(name : string, title: string): string{
    local newName = title + " " + name;
    return newName;
}

function applyCount(name: string, count: number|null): string{
    if(count == null)
        return name;
    let romanNumber: string = strlib.getRomanicNumber(count);
    local newName = name + " " + romanNumber
    return newName;
}

function removeCount(name: string): string {
    let numOfCharacter: number = strlib.getPosOfFirstFromRight(name, ' ');
    let newFirstName: string = strlib.chopFromRight(name, numOfCharacter);
    return newFirstName;
}

return {
    removeCount,
    removeTitle,
    applyCount,
    applyTitle
}


