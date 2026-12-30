# Roblox Starter Templates

Open-source collection of lightweight, modular Luau scripts, UI helpers, and starter templates for Roblox Studio. Built to help solo and beginner developers prototype faster without reinventing core systems.

## What's Inside
- `ServerScriptService/Leaderstats.lua` — Simple coins/points leaderstats setup
- `ServerScriptService/DataStoreManager.lua` — Auto-saving player progress with DataStores
- `ReplicatedStorage/CoinPickupModule.lua` — Smooth floating & rotating coin pickup system
- `StarterGui/MenuController.lua` — Client UI manager for smooth sliding/pop-up screens
- `ReplicatedStorage/RemoteEventHelper.lua` — Safe creation and lookup of RemoteEvents
- `ServerScriptService/GamePassManager.lua` — Cached GamePass ownership checks and purchase sync
- `ReplicatedStorage/CooldownManager.lua` — Lightweight cooldown helper for actions and remotes

## How to Use
1. Copy the scripts into matching services in Roblox Studio (`ServerScriptService`, `ReplicatedStorage`, `StarterGui`).
2. Tweak config variables at the top of scripts.
3. For `DataStoreManager`, make sure to enable "Enable Studio Access to API Services" in Game Settings.

## License
MIT
