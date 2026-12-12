# Playbook: Unity Game Engineering (`Game_Unity`)

> Grounded in Official Unity Documentation (`docs.unity3d.com`). Engine access is abstracted: `COMPILE`, `TEST`, `PLAYTEST`, `EDIT_ASSET`, and `CHECKPOINT` are defined in `00_Company_Rules/HARNESS.md`.
> Supports **two selectable modes** per project (`Indie` vs `Jam`), configured in `01_Project/Departments/Game_Unity.md`.

---

## 1. Selectable Architecture Modes

### Mode A: `Indie` (Structured 3-Layer + `.asmdef` — Medium / Full Indie Games)
1. **Decoupled 3-Layer C# Architecture:**
   - **Plain C# Core (`Core/`):** Pure game rules, math, state machines, and progression logic with **zero `MonoBehaviour` inheritance**. Must be unit-testable in fast **EditMode NUnit tests**.
   - **ScriptableObjects (`Data/`):** Immutable/shared config assets, item/enemy stats, and cross-scene event channels to eliminate fragile scene-to-scene or prefab-to-prefab coupling.
   - **Thin `MonoBehaviour` (`Runtime/`):** Engine lifecycle glue (`Awake`, `OnEnable`, `Update`, `FixedUpdate`, Physics, Animator, VFX/Audio) delegating logic to Plain C# Core.
2. **Assembly Definitions (`.asmdef`):**
   - Split assemblies (e.g., `Game.Core`, `Game.Runtime`, `Game.UI`, `Game.Editor`, `Game.Tests.EditMode`, `Game.Tests.PlayMode`) to keep domain reloads fast and enforce clean one-way dependencies (`UI -> Runtime -> Core`, never reverse).
3. **Automated Tests:** Add focused **EditMode** NUnit tests for `Core/` systems and **PlayMode** tests for critical multi-frame gameplay flows.

### Mode B: `Jam` (Lightweight MonoBehaviour-First — 1–3 Day Prototypes / Game Jams)
1. Write direct, clean, well-named `MonoBehaviour` components without mandatory `.asmdef` splits or Pure C# extraction overhead when speed is critical.
2. Still keep serialized config fields cleanly grouped (`[Header(...)]`, `[SerializeField]`), validate Nulls safely, and keep the `COMPILE` and `PLAYTEST` checks active so the build never breaks before submission.

### Future Scale-Up Notes (Optional — Do NOT Enable by Default)
- For large multi-year / studio-scale Unity projects later, `Indie` mode can optionally adopt a DI container (`VContainer` / `Zenject`), `Addressables` for memory-budgeted streaming, and `UniTask` for zero-alloc async workflows.

---

## 2. Hot-Path Performance & Memory Hygiene (Both Modes)
1. **Zero-GC in `Update` / `FixedUpdate`:**
   - Do NOT allocate heap objects, use LINQ (`.Where()`, `.Select()`), allocate closures/lambdas, or trigger value-type boxing inside per-frame loops.
2. **Cache References:** Cache `GetComponent<T>()`, `Camera.main`, and `WaitForSeconds` in `Awake`/`Start` (never per-frame `Find*` or repeated `GetComponent`).
3. **Object Pooling:** Reuse frequently spawned projectiles, enemies, hit numbers, and VFX instead of repeated `Instantiate()` / `Destroy()`.
4. **Input & Lifecycle Safety:** Always pair event subscriptions in `OnEnable()` with unsubscriptions in `OnDisable()` to prevent memory leaks and missing-reference exceptions on scene unload.

---

## 3. Verification, Safe Mutation & Playtest Workflow
1. **Ground every API before writing C# (no invented APIs):**
   - Read `Packages/manifest.json`, `ProjectSettings/ProjectVersion.txt`, and the surrounding code.
   - When the engine bridge can introspect, use it (`PLAYTEST` or `unity command --query`) to confirm a member exists on the installed type. Otherwise read the package source under `Library/PackageCache/`.
2. **Safe scene and asset edits (`EDIT_ASSET`):**
   - Prefer typed engine edits; **never manually edit an open or dirty `.unity` / `.prefab` YAML** on disk while the Editor is open.
   - Every asset keeps its paired `.meta` file.
   - One writer at a time. Save or close a prefab stage before another worker edits it.
3. **Compile, playtest, and tests:**
   - `COMPILE` with 0 errors before marking any slice `DONE`.
   - `TEST` for EditMode and PlayMode; `PLAYTEST` for the regression pass.
   - **Concurrency rule:** one test or playtest session at a time. Never launch a second Unity Editor for the same project (Unity holds a per-project lock).

---

## 4. Unity Game UI / HUD Gate (`uGUI` / `UI Toolkit`)
1. **`Active` vs `Auto` UI Rule:**
   - **`Active` Mode:** Follow `Art_Direction.md` and pass the `HUMAN_GATE` (3 visual concepts + non-designer questions) before implementing menus, HUDs, inventory screens, or dialogue overlays.
   - **`Auto` Mode (`Full Bypass in Auto`):** Run `CHECKPOINT` first, then implement UI directly from `Art_Direction.md` plus the anti-slop clarity and contrast rules, and verify in PlayMode.
2. **Unity-Specific UI Rules (Instead of Web HTML/CSS):**
   - Configure `CanvasScaler` (`Scale With Screen Size`) or responsive `UI Toolkit` USS flex/grid rules plus safe-area handling across `16:9` desktop and the target mobile ratios.
   - Keep text legible (TextMeshPro / USS font scaling), with clear keyboard, gamepad, and pointer focus states, and zero AI slop clutter.
   - Verify live in PlayMode with `PLAYTEST` and a capture.

---

## 5. `Active` vs `Auto` Execution Pace (Unity)
1. **`Active` Mode (Co-Dev with Human):**
   - Use for the **3-Concept UI Gate**, **Game Feel / Juice tuning** (physics feel, camera damping, combat pacing), and **Scene/Level composition**.
   - Loop: the agent tunes C# and ScriptableObjects, then `PLAYTEST`, then the human plays and refines live.
2. **`Auto` Mode (Full Auto / Overnight):**
   - **Mandatory pre-auto `CHECKPOINT` FIRST:** commit a Git checkpoint on the feature branch before any Auto edits. Save open scenes first.
   - **Parallel Code, Serial Editor:** in `Indie` mode, Tier 3 workers (`SPAWN_WORKER` + `WORKSPACE`) may edit separate `Core/` pure C# files and EditMode tests. Tier 2 lands the slices and runs the **serial** engine operations (`COMPILE`, `EDIT_ASSET`, `TEST`, `PLAYTEST`) on the single Unity Editor instance.
   - Stop after 3 failed retries or 15 steps. Log the checkpoint ref and the `First Thing for Human to Playtest` in `MORNING_REPORT.md`.
