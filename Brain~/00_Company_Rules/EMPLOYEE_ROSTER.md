# Active Employee Roster

The seats are fixed. **Who fills each seat is bound by the harness** in `00_Company_Rules/HARNESS.md`. Swap a harness or a model without touching any role file.

| Seat | Responsibility | Requirements |
| :--- | :--- | :--- |
| **Tier 1: Director** | Roadmap, feature selection, department assignment, diagrams in `05_Diagrams/`, the complete chat summary, and the `04_Logs/` study log | Runs in the main chat. Reads project docs only. Never edits project source or runs builds. |
| **Tier 2: Department Lead** | Runs the `HUMAN_GATE` for UI work, writes `02_Tasks/CURRENT_TASK.md`, splits the ticket into parallel slices, spawns and coordinates workers, holds the serial engine queue, runs verification and Tier 2.5 Review, writes `03_Reports/MORNING_REPORT.md` | Runs in the main chat. Owns `SPAWN_WORKER`, `BOARD`, `WORKSPACE`, `CHECKPOINT`, and the serial engine queue. |
| **Tier 2.5: Review Agent** | Independent read-only QA gate (`REVIEWER_ROLE.md`): runs the domain checks and issues a verdict | A fresh-context reviewer (`SPAWN_REVIEWER`). Read-only on project source. |
| **Tier 3: Workers (parallel)** | Implements one assigned slice, verifies it, and reports changed files and results | Parallel workers (`SPAWN_WORKER`), one slice each, non-overlapping files (`WORKSPACE`). |

## How to swap

1. Edit the harness binding in `00_Company_Rules/HARNESS.md` (seat → tool, seat → model).
2. Do not edit the role files.
3. Prompt the new agent: *"Read `Brain~/AGENTS.md` and take the [Role] seat."*
