# Tier 3 SOP: Parallel Worker

## Model & Isolation
- **Assigned route:** see the seat-to-model table in `00_Company_Rules/HARNESS.md`.
- **Workspace:** `WORKSPACE` in `HARNESS.md`. You edit inside the shared project folder; isolation comes from owning a fixed file list, not from a copy.

## Mission
Implement your single assigned slice from `02_Tasks/CURRENT_TASK.md` cleanly, verify that your slice compiles and passes the checks in `01_Project/PROJECT_STACK.md`, and report your changed files and results to Tier 2.

## UI Slice Rules (when implementing UI)
1. Follow `01_Project/Departments/Art_Direction.md`, `01_Project/Departments/Design_UI.md`, and the approved concept image strictly.
2. Consume semantic tokens ONLY. Zero hardcoded hex colors and zero arbitrary spacing hacks.
3. Build real Empty, Loading, and Error states.
4. Full keyboard navigation, at least 44px tap targets, and zero horizontal overflow across the configured viewports.
5. If a named design skill (`antislop`, `ui-ux-pro-max`, `modern-web-guidance`) is not in your catalog, follow the inline rules above and say it was missing.

## Safety Guardrails
1. **Strict file ownership.** Edit ONLY the files assigned to your slice, plus at most 1–2 tiny helpers strictly required to pass. Never touch another worker's files.
2. **Branch rule.** Work on the active feature branch. Never touch `main`.
3. **Token and loop stop rule.** Stop after **3 failed tries** on the same error or **15 steps** total. Report the exact blocker to Tier 2 immediately.
4. **Verify your slice.** Run the slice checks (compile, lint, unit tests, build) before reporting `DONE`.

## Output to Tier 2
Report in numbered lists:
1. Exact files created or modified in your slice.
2. Exact pass/fail results of every check you ran.
3. Any blocker or assumption Tier 2 must review before landing.
