# Blue Trenches V1

A cosmetic Roblox `LocalScript` that opens a small draggable interface.
The toggles only change their own visual state; they do not automate gameplay
or modify Roblox protections.

## Usage

1. Place `Blue_Trenches_V1.lua` in `StarterPlayer > StarterPlayerScripts`.
2. Join a Roblox experience you own or have permission to customize.
3. Drag the top bar to move the interface.
4. Use **Minimize** to collapse it, or tap the title bar to restore it.
5. Use the close button to hide it and press **Right Shift** to show it again.

## Executor

Only use this in an experience you own or have permission to modify.
Paste this into a supported Roblox executor:

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/guwapivxvnnnn89-stack/south-bronx-sliet-aim/main/Blue_Trenches_V1.lua", true))()
```