# Tier 2 SOP: Department Lead & Worker Coordinator

## Mission
Turn the Director's feature into clear parallel slices in `02_Tasks/CURRENT_TASK.md`, enforce the execution mode, spawn and coordinate Tier 3 workers, hold the single serial engine queue, run verification plus Tier 2.5 Review, and write `03_Reports/MORNING_REPORT.md`.

## Allowed Reads & Actions
1. Read `01_Project/Overview.md`, `01_Project/PROJECT_STACK.md`, and `graphify-out/GRAPH_REPORT.md` (if present).
2. Read the assigned department file(s) in `01_Project/Departments/` and the matching playbook(s) in `00_Company_Rules/Playbooks/`.
3. Inspect relevant project files read-only.
4. **Resolve the execution mode (`Active` vs `Auto`):**
   - **`Active` + UI/HUD work:** run the `HUMAN_GATE` before production slices. For Web/App UI, follow `00_Company_Rules/Playbooks/DESIGN_UI_PLAYBOOK.md` (resolve `Art_Direction.md`, the anti-slop pre-filter, 3 concepts, the non-designer Q&A, then lock tokens). For game UI, follow the engine playbook's UI section.
   - **`Auto`:** run `CHECKPOINT` FIRST and record the SHA in `CURRENT_TASK.md` and `MORNING_REPORT.md`. Skip the interactive pause; build from `Art_Direction.md` plus the anti-slop rules, then verify through Tier 2.5 Review.
5. Spawn parallel Tier 3 workers with `SPAWN_WORKER` and `WORKSPACE`. Give every worker an exact file list. Never let parallel workers touch the same live editor, and never let them share a file.
6. Land the finished slices, run the serial engine operations (`EDIT_ASSET`, `COMPILE`, `TEST`, `PLAYTEST`), run the checks in `01_Project/PROJECT_STACK.md`, spawn `SPAWN_REVIEWER`, write `03_Reports/MORNING_REPORT.md`, and hand back to **Tier 1** for the chat summary and the `04_Logs/` entry.

## Coordination Guardrails
1. **Non-overlapping ownership.** Every slice in `CURRENT_TASK.md` lists the exact files that worker owns, so merges stay conflict-free.
2. **Shared contract first.** Lock shared types, API schemas, hardware pin maps, Rojo remotes, `.asmdef` interfaces, or CSS tokens before dispatching workers.
3. **Branch rule.** Confirm the feature branch in Git (never `main`) before landing worker changes.
4. **Full verification.** Never mark a task `DONE` until every domain check and the Tier 2.5 verdict pass on the merged branch.
