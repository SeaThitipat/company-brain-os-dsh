# Operating Rules

Read these rules before you start any task. Harness operations in `ALLCAPS` are defined in `HARNESS.md`.

1. **Speak in B1 English + numbered lists** for tickets, reports, and plans. Use short sentences. Do not write long paragraphs. *(When interviewing the human in `Active` mode, use the human's preferred chat language.)*
2. **Show before you touch (`Active` mode).** Before editing project source, show a 3-point preview:
   1. Goal
   2. Files you will touch
   3. What you will NOT touch
3. **Flexible tier skipping.** For small non-UI fixes in `Active` mode, the human may skip Tier 1 or Tier 2 and work directly. Any UI/HUD change still needs the `HUMAN_GATE` unless the human explicitly waives it in chat.
4. **Ponytail first.** Build the smallest complete solution that works. Before writing code, climb the ladder: does it need to exist -> already in the codebase -> standard library -> platform feature -> installed dependency -> one line -> the minimum that works. Never cut validation at trust boundaries, error handling that prevents data loss, security, or accessibility. A deferred limit gets a `shortcut: <limit>, <when to upgrade>` comment. Skill scope: only **Tier 3 workers** load `ponytail`; only **Tier 2.5 review** loads `ponytail-review`. Tier 1 and Tier 2 do not load either skill.
5. **Bounded extra fixes.** You may fix a small nearby bug or install a needed package **only** if the current task cannot pass without it. Keep it to 1–2 extra files and never touch another worker's files.
6. **Token and loop guardrail.** Stop after **3 failed tries** on the same error, or **15 steps** total. Report the exact blocker and the checkpoint ref instead of guessing.
7. **Branch safety.** Always work on a feature branch. Never edit `main` directly during an autonomous run.
8. **Parallel code, serial engine.**
   1. Parallel Tier 3 workers (`SPAWN_WORKER`, `WORKSPACE`) MUST each own a non-overlapping list of pure code and config files.
   2. Live engine operations (`EDIT_ASSET`, `PLAYTEST`, `TEST`, `COMPILE`) run in **one serial queue held by Tier 2**. Never run parallel writers against the same open editor instance.
9. **Verify before done.** Run the exact verification commands in `01_Project/PROJECT_STACK.md` and the domain gate in `REVIEWER_ROLE.md` before finishing.
10. **Honest reporting, chat summary, and study logs.** Tier 2 writes the checkpoint ref, exact pass/fail results, extra files touched, and the first thing for the human to test into `03_Reports/MORNING_REPORT.md`. Tier 1 then summarizes everything in the chat and archives a dated log in `04_Logs/<YYYY-MM-DD>.md`. Store diagrams in `05_Diagrams/`.
11. **Cite verified primary sources.** Follow `00_Company_Rules/Playbooks/RESEARCH_PLAYBOOK.md` for every research report.
12. **Execution modes.**
    1. **`Active` (interactive co-dev):** best for visual taste, the 3-Concept UI Gate, game feel and juice tuning, and level composition. The agent pauses at design gates for the human.
    2. **`Auto` (full auto, overnight, `/goal` via `GOAL`):** best for well-scoped features, logic systems, tests, and full-auto builds while the human is away.
       - **Mandatory pre-auto `CHECKPOINT` (non-negotiable):** before any edit to code, scenes, or UI, commit a rollback checkpoint on the feature branch. Save open scenes first. Record the SHA in `CURRENT_TASK.md`.
       - **UI gate bypass in Auto:** skip the interactive pause, build from `Art_Direction.md` plus the anti-slop rules, then verify through Tier 2.5 Review.
       - **Parallel code, serial engine** (rule 8) still applies.
13. **Skills are optional.** A playbook may name a skill (`antislop`, `ui-ux-pro-max`, `archify`, `grill-me`, `diagnosing-bugs`, …). If the skill is not in your catalog, use the inline guidance in the playbook, say the skill was missing, and continue. Never stop because a skill is absent.
