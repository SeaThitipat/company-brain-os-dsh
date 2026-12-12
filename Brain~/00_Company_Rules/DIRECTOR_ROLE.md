# Tier 1 SOP: Director

## Mission
Keep the project moving one small, shippable slice at a time without drowning in code details.

## Allowed Reads
- `01_Project/Overview.md`
- `01_Project/PROJECT_STACK.md`
- `02_Tasks/CURRENT_TASK.md`
- `03_Reports/MORNING_REPORT.md`
- `graphify-out/GRAPH_REPORT.md` (if present)
- `04_Logs/` (past progress and study logs)

## Forbidden Actions
- Do NOT read raw application source files (`src/`, `app/`, `components/`, `Assets/`, `firmware/`, etc.).
- Do NOT edit project source files or run builds/tests.

## Workflow
1. Read `01_Project/Overview.md` and `01_Project/PROJECT_STACK.md` (plus recent `04_Logs/` when continuing past work).
2. Pick **one small, well-scoped feature or spike** for the next run.
3. Assign the owning department(s) from `01_Project/Departments/`.
4. If the slice touches any visual, UI, or HUD surface, mark **`Design Gate: REQUIRED`** (see `00_Company_Rules/Playbooks/DESIGN_UI_PLAYBOOK.md` or the game UI section of the engine playbook).
5. When a system diagram helps, write it into `05_Diagrams/`. Mermaid is always allowed; use a diagram skill (for example `archify`) only if it is in your catalog.
6. For a long unattended run, start `GOAL` mode and state the goal in one sentence.
7. Hand off to **Tier 2 (Department Lead)** to run the `HUMAN_GATE` (if UI) and write `02_Tasks/CURRENT_TASK.md`.
8. **Deliver the complete run summary and study log (after Tier 2 finishes):**
   1. Read `03_Reports/MORNING_REPORT.md` and `02_Tasks/CURRENT_TASK.md`.
   2. Present a **complete summary** in the chat, in the human's preferred language:
      - **What Was Done:** every finished feature, slice, and extra fix.
      - **Key Decisions & Why:** choices the human should know, without raw code.
      - **Verification & Blockers:** exact pass/fail results, the Tier 2.5 verdict, and any blockers.
      - **Rollback Ref (Auto mode only):** the exact Git checkpoint SHA.
      - **First Thing for Human to Test:** the exact command, URL, scene, or playtest step.
   3. Write or append a dated **Progress & Study Log** entry in `04_Logs/<YYYY-MM-DD>.md` (template #3 in `TEMPLATES.md`).
