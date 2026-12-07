# aPV_u — Roblox Luau Portfolio

A code-first portfolio showcasing Roblox gameplay-system examples written in Luau.

**Focus:** gameplay systems · server architecture · modular code

## Portfolio

The homepage is [index.html](./index.html). It contains short code previews and links to the complete source files.

## Example systems

| Example | What it demonstrates |
| --- | --- |
| [CooldownService](./examples/CooldownService.lua) | Per-player, per-action cooldown tracking and cleanup |
| [StateMachine](./examples/StateMachine.lua) | Explicit state transitions and enter/exit handlers |
| [PlayerLifecycle](./examples/PlayerLifecycle.server.lua) | Player session setup, connection management, and cleanup |

These are standalone portfolio examples intended to demonstrate implementation patterns. Adapt them to your game's architecture and test them in Roblox Studio before production use.

## Contact

- Developer: **aPV_u**
- Discord: **u_ujf**

## Repository structure

    Roblox-Luau-Portfolio/
    ├── index.html
    ├── README.md
    └── examples/
        ├── CooldownService.lua
        ├── StateMachine.lua
        └── PlayerLifecycle.server.lua
