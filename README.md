# Birds Support

Two small Lua modules with which [Project Birds](https://www.patreon.com/c/MrRealistic) runs without MoonSDK and MoonAdditions.

It is part of [my custom GTA San Andreas mod set](https://github.com/Jorl17/gtasa-mods), the way in which I play the game. That repository lists all the parts.

## What you need

- GTA San Andreas **1.0 US**
- [MoonLoader](https://www.blast.hk/moonloader/) 026
- [Project Birds](https://www.patreon.com/c/MrRealistic)

## Install

1. Install MoonLoader and Project Birds.
2. Put the two files from `lib` into `moonloader/lib` in the folder of the game. Do not do this when you have the original modules, because other scripts can need the rest of them.
3. Start the game. To remove them, delete the two files.

I install my own setup with [App Recipes](https://github.com/Jorl17/app-recipes), my personal tool that puts a whole modded game together from a recipe. You do not need it for this.

## How it works

Project Birds uses only a few functions of the two modules. The files here contain only those.

## Test

`test.c` runs the modules and the start of Project Birds in the `lua51.dll` of MoonLoader, with stand-ins for the functions of the game.

## Licence

GNU General Public License, version 3, see [LICENSE](LICENSE). GTA San Andreas belongs to Rockstar Games, and the other mods to their authors.
