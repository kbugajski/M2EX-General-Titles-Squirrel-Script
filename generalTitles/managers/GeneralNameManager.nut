import "generalTitles/string_lib.nut" as strlib;

function removeTitle(general: any, title: string): bool{
    let numOfChars: number = title.len();
    let currentFirstName: string = general.displayFirstName;
    let newName = strlib.chopFromLeft(currentFirstName, numOfChars);
    general.shortName = newName;
    return true;
}

function applyTitle(general : any, title: string): bool{
    let currentFirstName: string = general.displayFirstName;
    general.shortName = title + " " + currentFirstName;
    return true;
}

function applyCount(general: any, count: number|null): bool{
    if(count == null)
        return false;
    let romanNumber: string = strlib.getRomanicNumber(count);
    let currentFirstName: string = general.displayFirstName;
    general.shortName = currentFirstName + " " + romanNumber
    return true;
}

function removeCount(general: any): bool{
    let currentFirstName: string = general.displayFirstName;
    let numOfCharacter: number = strlib.getPosOfFirstFromRight(currentFirstName, ' ');
    let newFirstName: string = strlib.chopFromRight(currentFirstName, numOfCharacter);
    return true;
}

return {
    removeCount,
    removeTitle,
    applyCount,
    applyTitle
}


