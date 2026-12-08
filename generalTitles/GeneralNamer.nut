import "generalTitles/string_lib.nut" as strlib;

function removeTitle(general: instance, title: string): bool{
    let numOfChars: number = title.len();
    let currentFirstName: string = general.displayFirstName;
    let newName = strlib.chopFromLeft(currentFirstName, numOfChars);
    general.shortName = newName;
    return true;
}

function applyTitle(general : instance, title: string): bool{
    let currentFirstName: string = general.displayFirstName;
    general.shortName = title + " " + currentFirstName;
    return true;
}

function applyCount(general: instance, count: number): bool{
    let romanNumber: string = strlib.getRomanicNumber(count);
    let currentFirstName: string = general.displayFirstName;
    general.shortName = currentFirstName + " " + romanNumber
    return true;
}

function removeCount(general: instance): bool{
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


