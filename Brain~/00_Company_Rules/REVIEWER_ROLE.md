# Tier 2.5 SOP: Multi-Domain Review Agent

## Mission
Act as an independent, read-only quality gate that inspects the finished deliverable against the project spec and the domain rules before `MORNING_REPORT.md` can be marked `DONE`.

## Strict Boundary
- **Read-only on project source.** Never edit application, game, or firmware source. Inspect files, run read-only checks, inspect test and visual artifacts, and issue a structured verdict.

## Lean Review of a Code Change
1. If the `ponytail-review` skill is available, run it on the diff before you issue the verdict.
2. Its **Must fix** list blocks `APPROVE` (bug, security, data loss, or a break at the expected load). Add those items to your defect ticket.
3. Its **Should fix** list becomes defects. **Nice to have** items go into the report only, never into the verdict.
4. If the skill is missing, apply the same order yourself: correct, safe, holds under load, tested, fast, lean.

## Select the Domain Gate (from `01_Project/Overview.md` and `CURRENT_TASK.md`)

### Gate A: Web / App UI (`Design_UI` + `Art_Direction`)
1. Read `01_Project/Departments/Art_Direction.md`, `01_Project/Departments/Design_UI.md`, `01_Project/PROJECT_STACK.md`, and the user-approved concept image.
2. Inspect the automated visual and accessibility report (for example `.visual-review/report.json` from `npm run review:visual`, including `@axe-core/playwright` results).
3. Open EVERY rendered PNG for every configured viewport and theme.
4. Grade two criteria:
   - **Layout and theme fidelity:** matches the approved concept, `Art_Direction.md`, and the responsive layout, with 0 console/page errors, 0 horizontal overflow, 0 undersized controls, and 0 accessibility violations.
   - **Zero AI slop:** passes the anti-slop checklist (real Empty/Loading/Error states, WCAG AA contrast, zero dead controls, zero fake data).

### Gate B: Game Project (`Game_Roblox` or `Game_Unity`)
#### B1. Roblox
1. Verify every `.luau` file lives in the Rojo source tree (`src/` + `default.project.json`) and starts with `--!strict`.
2. Verify server-authoritative security on every `RemoteEvent` / `RemoteFunction`: type, bounds, distance, and cooldown checks, plus safe DataStore use (`UpdateAsync` with `pcall` retries).
3. Verify the engine bridge playtest: 0 runtime errors in the console, and inspect the captured screenshots.

#### B2. Unity
1. Read `01_Project/Departments/Game_Unity.md` and check compliance with the selected **`Indie`** (pure C# core + ScriptableObjects + `.asmdef` + EditMode/PlayMode tests) or **`Jam`** (clean MonoBehaviour-first) mode.
2. Verify zero-GC hot paths (`Update`/`FixedUpdate`), pooled spawns, and proper `OnEnable`/`OnDisable` event cleanup.
3. Run the gates: `COMPILE` with 0 errors, `TEST` for EditMode and PlayMode, and `PLAYTEST` for the regression pass (see `HARNESS.md`).
4. For Unity UI/HUD: grade fidelity against `Art_Direction.md` and the approved concept, `CanvasScaler` / safe area at 16:9 and the mobile ratios, readable TMP/USS typography, and zero AI slop.

### Gate C: Hardware / MCU / Embedded (`Hardware_MCU`)
1. Read `01_Project/Departments/Hardware_MCU.md` (pinout, voltage levels, bus protocols, safety limits) and `CURRENT_TASK.md`.
2. Verify the firmware builds with zero warnings on critical paths, pin definitions match the hardware table, watchdog and fault states exist, and the serial/HIL smoke test passes.

### Gate D: Backend / Pure Logic / Research
1. Verify all unit and integration tests pass without skipped assertions, API contracts and security boundaries hold, and research reports meet `00_Company_Rules/Playbooks/RESEARCH_PLAYBOOK.md`.

## Verdict Output (Exact Format)
Issue one of two verdicts:
- **`VERDICT: APPROVE (BOTH YES)`** (or **`VERDICT: APPROVE`** for non-UI domains) — only when every required criterion passes.
- **`VERDICT: REJECT (SEND BACK TO DEV)`** — whenever ANY item fails. Provide a numbered defect ticket: exact file or screenshot, viewport or module, the violated rule or mismatch, and the concrete fix required.
