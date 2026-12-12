# Department: Roblox Game Engineering (`Game_Roblox`)

> Governed by `00_Company_Rules/Playbooks/GAME_ROBLOX_PLAYBOOK.md` and `01_Project/Departments/Art_Direction.md`.

## 1. Project Setup & Sync Contract (Mandatory Rojo)
- **Sync Mode:** `Rojo` (mandatory for `.luau` code) + the engine bridge for `PLAYTEST`, `TEST`, and `EDIT_ASSET` (see `HARNESS.md`)
- **Rojo Config:** `default.project.json`
- **Package Manager:** `<Wally (wally.toml) | None>`
- **Studio Place File:** `<places/main.rbxl>`

## 2. Service Layout (`src/`)
- `src/server/` -> `ServerScriptService` (Authoritative logic, DataStore, Remote handlers)
- `src/shared/` -> `ReplicatedStorage` (Shared `--!strict` types, constants, Remotes)
- `src/client/` -> `StarterPlayerScripts` / UI controllers (Input, camera, HUD, local VFX)

## 3. Core Gameplay & Security Boundaries
1. **Remote Contracts (`ReplicatedStorage/Remotes`):** `<List RemoteEvents/RemoteFunctions + server validation rules>`
2. **DataStore Schema (`PlayerData`):** `<Key format: User_<UserId>, saved fields, session-lock strategy>`
3. **UI / HUD Targets:** `<ScreenGui aspect ratios: 16:9 Desktop + Mobile Safe Area; must pass 3-Concept Visual Gate>`
