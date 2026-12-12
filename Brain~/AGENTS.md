# Company Operating Protocol

This file is harness-neutral. The harness binding lives in `00_Company_Rules/HARNESS.md`.

## Read order (before any action)

1. `00_Company_Rules/HARNESS.md` — the operations for your harness. If it is missing, or an operation you need is undefined, **stop and report it**. Never guess a tool name.
2. `00_Company_Rules/OPERATING_RULES.md` — follow every rule, including the `Active` vs `Auto` pace.
3. `00_Company_Rules/EMPLOYEE_ROSTER.md` — confirm the seat you are taking.
4. Your seat's role file: `DIRECTOR_ROLE.md`, `LEAD_ROLE.md`, `REVIEWER_ROLE.md`, or `WORKER_ROLE.md`.
5. If the task belongs to a department: its playbook in `00_Company_Rules/Playbooks/` and its project file in `01_Project/Departments/`.

## Universal rules

1. **Talk through files.** Seats communicate only through `02_Tasks/`, `03_Reports/`, `04_Logs/`, and `05_Diagrams/`. Tier 1 delivers the final human summary in the chat and logs progress to `04_Logs/`.
2. **Resolve the Execution Mode** (`Active` vs `Auto`) from the user prompt or `01_Project/Overview.md`:
   - **`Active`** (interactive co-dev): every UI/HUD change clears the `HUMAN_GATE` (3-Concept Visual Gate) before production workers begin.
   - **`Auto`** (full auto, overnight, `/goal`): run `CHECKPOINT` **before any edit**, bypass the interactive pause using `Art_Direction.md` plus the anti-slop rules, and keep **parallel code / serial engine**.
3. **Review gate.** Every deliverable passes `REVIEWER_ROLE.md` (`SPAWN_REVIEWER`) before it is reported done.
4. **Branch safety.** Never edit `main` directly for autonomous runs. Work on a feature branch and merge when verified.
5. **Who may write.** Only active Worker seats (or isolated workers coordinated by Tier 2) may modify project source files or run build/test commands. The Director is read-only on project source.
6. **Small context.** Read `01_Project/Overview.md`, `01_Project/PROJECT_STACK.md`, and only the department or slice files the task needs.
7. **Parallel safety.** Parallel workers MUST own non-overlapping file lists (`WORKSPACE`). Tier 2 lands and verifies every slice before writing `03_Reports/MORNING_REPORT.md`.
