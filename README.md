# Advent of Code 2026

https://adventofcode.com/2026

I am going to be using and learning [Lua](https://www.lua.org/) as I am doing these puzzles for fun!

May skip on the part 2 sections and go back to other years if I'm done sooner.

## my layout

> [!WARNING] 
> I don't include the puzzle or the inputs as requested by the creators of [AoC](https://adventofcode.com/2026/about#faq_copying)

```
/tools/ -> any tools for setting up files/directories
/day#
    `/inputs` -> my inputs
        - `exmaple.txt` -> the example given to test with
        - `part1.txt`   -> actual puzzle input
    `day#.lua` -> source code
    `puzzle.txt` -> puzzle info
```

## Getting started with Lua

- [Lua getting started guide](https://www.lua.org/start.html)
- [Lua Binaries](https://luabinaries.sourceforge.net/)
- [Lua Docs](https://www.lua.org/docs.html)
- [Nicer Lua Docs](https://luadocs.com/docs/)
- [Ref Manual](https://www.lua.org/manual/5.1/)

## Stars

- [x] Day1
- [ ] Day2
- [ ] Day3
- [ ] Day4

## Debugging in VS Code

Install the `Lua Debug` extension by actboy168

The local `.vscode/launch.json` is ignored by Git. If it is missing, create it
with this configuration:

```json
{
    "version": "0.2.0",
    "configurations": [
        {
            "name": "Lua: Debug current file",
            "type": "lua",
            "request": "launch",
            "program": "${file}",
            "cwd": "${workspaceFolder}",
            "luaVersion": "lua51",
            "console": "integratedTerminal",
            "stopOnEntry": true
        }
    ]
}
```

> [!NOTE] 
> On older Linux distributions, a recent Lua Debug extension may require a newer
> glibc than the system provides. If the debugger does not start, check VS Code's
> debug output for errors and try an older extension version or a build compatible
> with your system.

> [!note]
> adding a shebang `#!/usr/bin/lua` breaks the lua debugger and the breakpoint placement