# Playbook: Roblox Game Engineering (`Game_Roblox`)

> Grounded in Official Roblox Creator Documentation (`create.roblox.com`). The engine bridge is abstracted: `PLAYTEST`, `EDIT_ASSET`, `TEST`, and `CHECKPOINT` are defined in `00_Company_Rules/HARNESS.md`.
> For Unreal Engine projects: reserved for a future `GAME_UNREAL_PLAYBOOK.md`.

---

## 1. Mandatory Toolchain Split (`Rojo` + engine bridge)
1. **Mandatory Rojo Source of Truth (Luau Code):**
   - All `.luau` scripts MUST live on disk under a **Rojo** project (`default.project.json`, e.g. `src/server/`, `src/client/`, `src/shared/`), managed with Git and optional **Wally** packages (`wally.toml`).
   - If a new Roblox project does not yet have Rojo configured, set up `default.project.json` and Rojo sync FIRST before writing gameplay code.
   - Rojo keeps parallel workers conflict-free: each worker owns separate `.luau` files.
2. **Engine bridge role (`PLAYTEST`, `EDIT_ASSET`, `TEST`):**
   - Use the engine bridge ONLY for:
     - **Playtesting and console QA** (`PLAYTEST`).
     - **Visual and tree inspection** (captures, instance tree).
     - **3D scene and model work** (`EDIT_ASSET`).
   - The concrete tool names are in `HARNESS.md`. If no bridge is mounted, do the file work, ask the human to playtest, and report that the bridge is missing.
   - **Strict Rule:** Do NOT edit Luau scripts inside the editor out-of-sync with the Rojo files on disk.

---

## 2. Client-Server Security Model (Server-Authoritative)
1. **Never Trust the Client:** Clients can spoof or spam any `RemoteEvent` / `RemoteFunction`.
2. **Mandatory Server Validation:** Every `RemoteEvent.OnServerEvent` and `RemoteFunction.OnServerInvoke` MUST validate on the server:
   - Argument types (`typeof(x) == ...`), string length caps, and `NaN` / `math.huge` / finite bounds on numbers (`x == x and math.abs(x) < ...`).
   - Context & permissions: player distance to target, inventory/currency balance, cooldowns/rate limits, and current match/round state.
3. **FilteringEnabled Respect:** Keep authoritative state (currency, health, cooldowns, round timers, damage calculation) on the server; replicate only needed presentation state to clients.

---

## 3. Luau Strict Typing & Service Boundaries
1. **Strict Mode Everywhere:** Start every script and module with `--!strict` on line 1.
2. **Explicit Types:** Define `type` / `export type` contracts in `ReplicatedStorage` for shared payloads and state; avoid casting to `any` unless wrapping untyped legacy APIs.
3. **Service Structure:**
   - `ServerScriptService/` — Authoritative game loops, combat/economy handlers, DataStore persistence.
   - `ReplicatedStorage/` — Shared `ModuleScript` types/constants/configs, `RemoteEvent`/`RemoteFunction` definitions, pure helper functions.
   - `StarterPlayerScripts/` (or `StarterGui/` controllers) — Input, camera, local prediction, UI/HUD, client VFX/audio.
4. **Modern Task & Cleanup Hygiene:**
   - Use `task.wait`, `task.spawn`, `task.defer`, `task.delay` (never legacy `wait()`, `spawn()`, `delay()`).
   - Disconnect `RBXScriptConnection`s and clean up temporary instances on `Destroying` / player leave (Trove/Janitor pattern) to prevent memory leaks.

---

## 4. DataStore & Persistence Rules
1. **Minimal Unified Stores:** Group player data into one primary store (e.g., `"PlayerData"`) instead of creating one DataStore per stat, keeping payloads well under the 4 MB key limit.
2. **Stable Keys:** Key records by `"User_" .. tostring(player.UserId)` (never mutable usernames/display names).
3. **Concurrency & Retries:** Use `UpdateAsync()` (not blind `SetAsync()`) with session-locking/version checks, wrapped in `pcall()` with exponential backoff retries, plus safe `BindToClose()` flush on server shutdown.

---

## 5. Roblox Game UI / HUD Gate (`GuiObject`)
1. **`Active` vs `Auto` UI Rule:**
   - **`Active` Mode:** Follow `Art_Direction.md` and run the `HUMAN_GATE` (3 visual concepts + non-designer questions) for all UI/HUD changes (Main Menu, HUD, Inventory, Shop).
   - **`Auto` Mode (`Full Bypass in Auto`):** Run `CHECKPOINT` first, then implement UI directly from `Art_Direction.md` plus the anti-slop clarity and contrast rules, and verify with `PLAYTEST` captures.
2. **Roblox-Specific UI Rules (Instead of Web HTML/CSS):**
   - Use responsive `Scale` sizing/positioning + `UIAspectRatioConstraint` / `UISizeConstraint` so layouts hold across `16:9` Desktop, Tablet, and Mobile touchscreens.
   - Respect `ScreenGui.IgnoreGuiInset` / topbar & mobile thumb safe areas; keep HUD unobtrusive during core gameplay.
   - Enforce readable contrast, clear focus/selection feedback (for Gamepad/Mouse/Touch), and zero AI slop (no cluttered glow/cards everywhere).
   - Verify live inside the editor with `PLAYTEST` captures across desktop and mobile device emulation.

---

## 6. `Active` vs `Auto` Execution Pace (Roblox)
1. **`Active` Mode (Co-Dev with Human):**
   - Use for the **3-Concept UI Gate**, **Game Feel / Juice tuning** (movement speed, jump arc, combat feedback), and **3D level composition**.
   - Loop: edit the Rojo script or editor scene, then `PLAYTEST`, then the human plays and tunes live.
2. **`Auto` Mode (Full Auto / Overnight):**
   - **Mandatory pre-auto `CHECKPOINT` FIRST:** commit a Git checkpoint on the Rojo files and save the place file before any Auto edits.
   - **Parallel Code, Serial Editor:** Tier 3 workers (`SPAWN_WORKER` + `WORKSPACE`) may edit separate `.luau` files in Rojo. Tier 2 runs the **serial** engine operations (`PLAYTEST`, `EDIT_ASSET` captures and scene work) one session at a time.
   - Stop after 3 failed retries or 15 steps. Log the checkpoint ref and the `First Thing for Human to Playtest` in `MORNING_REPORT.md`.
