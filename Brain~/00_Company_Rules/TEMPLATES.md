# Standard Templates

---

*(Write all tickets and reports in simple B1 English using numbered lists.)*

## 1. Parallel Task Ticket (`02_Tasks/CURRENT_TASK.md`)

```markdown
# Task: <Short Feature Title>
- **Department:** <Design_UI | Art_Direction | Game_Roblox | Game_Unity | Research | Hardware_MCU | App-Specific>
- **Execution Mode:** <Active | Auto>
- **Pre-Auto Checkpoint:** <git-sha | N/A (Active Mode)>
- **Design Gate Status:** <APPROVED (<concept-path.png>) | BYPASSED (Auto Mode) | N/A (Non-UI Task)>
- **Branch:** <e.g. feat/frontend-ui>
- **Coordinator:** Tier 2 Lead (main session)
- **Workers:** Tier 3 parallel workers (route: `HARNESS.md`, non-overlapping files)

## 3-Point Preview
1. **Goal:** <1 sentence describing what this change achieves>
2. **Files to Touch:** `<list of files across slices>`
3. **Will NOT Touch:** <other folders/departments>

## Parallel Worker Slices
### Slice A — `<worker-name>`
1. **Owns Files:** `<exact file paths>`
2. **Acceptance Criteria:**
   1. <Specific verifiable behavior>

### Slice B — `<worker-name>`
1. **Owns Files:** `<exact file paths>`
2. **Acceptance Criteria:**
   1. <Specific verifiable behavior>

## Verification Commands (Coordinator Runs After Merge — from `01_Project/PROJECT_STACK.md`)
- Typecheck / Compile: `<command or N/A>`
- Lint: `<command or N/A>`
- Tests: `<command or N/A>`
- Build: `<command or N/A>`
- Visual / Domain QA: `<command or N/A>`
```

---

## 2. Morning Report (`03_Reports/MORNING_REPORT.md`)

```markdown
# Morning Report — <YYYY-MM-DD>
- **Task:** <Task Title>
- **Execution Mode:** <Active | Auto>
- **Pre-Auto Checkpoint (Rollback Ref):** <git-sha | N/A>
- **Branch:** <Branch Name>
- **Status:** <DONE | PARTIAL | BLOCKED>

## What Finished
1. <Numbered summary of implemented slices>

## Verification Results
1. Typecheck / Compile: <PASS / FAIL / N/A>
2. Lint: <PASS / FAIL / N/A>
3. Unit Tests: <PASS / FAIL / N/A>
4. Production Build: <PASS / FAIL / N/A>
5. Domain / Visual Review: <PASS / FAIL / N/A>

## Errors or Blockers
1. <None, or exact error details if stopped>

## Extra Changes (If Any)
1. <None, or list extra file/package touched and why>

## First Thing for Human to Test
1. <Exact URL, command, board test, or scene to check first>
```

---

## 3. Progress & Study Log (`04_Logs/<YYYY-MM-DD>.md`)
*(Written or appended by Tier 1 Director after each run so you can study past project decisions and progress later.)*

```markdown
# Progress & Study Log — <YYYY-MM-DD>

## Run / Milestone: <Task Title> (`<Active | Auto>`)
1. **Goal & Why:** <Problem solved and context>
2. **What Was Done:** <Numbered summary of all implemented slices, files/areas, and extra fixes>
3. **Key Decisions & Trade-offs:** <Why approach X was chosen over Y>
4. **Verification & Outcome:** <Exact pass/fail checks + Tier 2.5 Review verdict>
5. **Checkpoint / Branch:** <Branch + Git SHA / Engine checkpoint>
6. **Notes for Future Study:** <Patterns learned, gotchas, or follow-ups>
```

---

## 4. Standalone Research Cartridge Template
*(Copy into `01_Project/` when running a pure research project instead of a build project.)*

- `01_Project/Overview.md` — Research goal, key questions, and scope.
- `01_Project/Departments/Sources.md` — Primary links, papers, docs, and credibility notes.
- `01_Project/Departments/Analysis.md` — Comparisons, trade-offs, and findings.
- `01_Project/Departments/Drafts.md` — Structured write-ups and final synthesis.
