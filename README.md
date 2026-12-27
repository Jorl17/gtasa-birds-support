# Birds Support

Lets you use [Project Birds](https://www.patreon.com/c/MrRealistic) without installing [MoonSDK](https://www.patreon.com/c/MrRealistic) and [MoonAdditions](https://github.com/THE-FYP/MoonAdditions). These two are large collections of functions for scripts, and [Project Birds](https://www.patreon.com/c/MrRealistic) uses only one function of each. The two small files here contain only those.

This is one part of [my custom GTA San Andreas mod set](https://github.com/Jorl17/gtasa-mods), the way in which I play the game.

## What you need

- GTA San Andreas **1.0 US** (`gta_sa.exe`). If you have the Steam or the Rockstar version, downgrade it to 1.0 US first.
- [MoonLoader](https://www.blast.hk/moonloader/) 026.
- [Project Birds](https://www.patreon.com/c/MrRealistic). The files here are made for version 2.0.

## Install

1. Install [MoonLoader](https://www.blast.hk/moonloader/) and [Project Birds](https://www.patreon.com/c/MrRealistic).
2. Download this repository. You do not have to build anything.
3. If you already have [MoonSDK](https://www.patreon.com/c/MrRealistic) or [MoonAdditions](https://github.com/THE-FYP/MoonAdditions) in `moonloader/lib`, stop here. You do not need these files, and other scripts can need the originals.
4. Close the game and copy `MoonSDK.lua` and `MoonAdditions.lua` from the folder `lib` into `moonloader/lib` in the folder of the game.
5. Start the game. The birds of [Project Birds](https://www.patreon.com/c/MrRealistic) should be there.

To remove them, delete the two files.

I normally install my whole game with [App Recipes](https://github.com/Jorl17/app-recipes), my personal installer. You do not need it here.

## How it works

- `MoonSDK.lua` contains `char.set_char_muted`, which stops a character from speaking. It calls the [MoonLoader](https://www.blast.hk/moonloader/) functions `disableCharSpeech` and `enableCharSpeech`.
- `MoonAdditions.lua` contains `get_current_weather`. It reads the weather of the game from `0xC81320` (`CWeather::OldWeatherType`).

## Test

The test runs the two files in the `lua51.dll` of [MoonLoader](https://www.blast.hk/moonloader/), with stand-ins for the functions of the game, and then loads the start of [Project Birds](https://www.patreon.com/c/MrRealistic) with them. You need [llvm-mingw](https://github.com/mstorsjo/llvm-mingw) to build it, and these files, which are not in this repository:

- `lua51.dll` from your own [MoonLoader](https://www.blast.hk/moonloader/),
- `ProjectBirds.luac` from your own [Project Birds](https://www.patreon.com/c/MrRealistic), in a folder `birds` next to the test.

Build and run it in the folder of this repository:

    i686-w64-mingw32-clang -O1 -static -o test.exe test.c
    test.exe <full path of lua51.dll> test.lua

## Licence

GNU General Public License, version 3, see [LICENSE](LICENSE). GTA San Andreas belongs to Rockstar Games, and the other mods belong to their authors. This project has no connection to them.
