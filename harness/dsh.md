---
harness: dsh
name: DeepSeek Harness (DSH)
status: stable
requires: subagent, filesystem, shell, skill, goal, and ask-user tools
---

# Harness binding: DeepSeek Harness (DSH)

This file is the **only** place that names DSH tools, models, and commands. Rules and playbooks call the operations below. If an operation is missing or unclear, **stop and report it**. Never guess a tool name.

## 1. Seats

| Seat | How it runs in DSH |
| :--- | :--- |
| **Tier 1: Director** | The main chat session. |
| **Tier 2: Department Lead** | The same main chat session, in a later phase. It writes the ticket, spawns workers, holds the engine queue, and writes the report. |
| **Tier 2.5: Review Agent** | A fresh `subagent` with a read-only brief. It returns the verdict. |
| **Tier 3: Workers** | `subagent` calls, one per slice. |

Why: a DSH subagent cannot talk to the human and cannot present the 3-Concept Gate. Both human-facing seats therefore stay in the main chat. Only work seats become subagents.

## 2. Operations

| Operation | DSH binding |
| :--- | :--- |
| `SPAWN_WORKER` | `subagent` — fresh context. Pass `description` (3–5 words), `prompt` (owns / must-not-touch / done-looks-like), `name`, and `provider`+`model` when the worker needs another route. Use `subagent_fork` only when the worker needs this conversation. Start independent workers together in one message so they run in parallel. |
| `SPAWN_REVIEWER` | `subagent` with a read-only brief. It must not edit files. It returns `VERDICT: APPROVE` / `VERDICT: OK` or `VERDICT: REJECT` plus numbered defects. |
| `BOARD` | Files: `02_Tasks/CURRENT_TASK.md` (live ticket) and `03_Reports/MORNING_REPORT.md` (result). Optional extra board: `team_task_create`, `team_task_list`, `team_task_get`, `team_task_update` — only when the root session has Team mode on. |
| `WORKSPACE` | One shared working folder. Workers see each other's edits at once. Isolation is **file ownership**: every slice lists exact files and no two slices share a file. `subagent` accepts `cwd`, but it only changes the start folder, not the filesystem. A git worktree (`create_worktree`, then a child `cwd`) is an escape hatch for large non-Unity runs; **never for Unity** — a new checkout has no `Library/` and reimports everything. |
| `CHECKPOINT` | `git add -A` then `git commit -m "checkpoint: pre-auto <task>"` on the feature branch. Save open scenes first. Record the SHA in `CURRENT_TASK.md` and `MORNING_REPORT.md`. No tags. |
| `COMPILE` | Unity: `unity recompile` (add `--strict` to fail on warnings). Read the real compiler output before reporting. |
| `TEST` | Unity: `unity test --mode EditMode` or `--mode PlayMode`, with `--filter` and `--output <path>`. Read the report file. |
| `PLAYTEST` | Unity live: discover the Editor command with `unity command --query <term>`, then `unity command <name> --json`. Headless: `unity test --mode PlayMode`. In `Active` mode the human playtests too. |
| `EDIT_ASSET` | Unity: the Editor command for scene, prefab, or asset work, discovered with `unity command --query`. **Never** hand-edit an open or dirty `.unity` / `.prefab` file on disk. |
| `HUMAN_GATE` | The main chat. Show 3 concepts with ①②③ markers, ask one multiple-choice round (`ask_user_question`), and wait for approval. Do not start production before the answer. |
| `GOAL` | `/goal` (the goal tool) for a long run with automatic continuation rounds. A normal prompt is fine for short runs. |
| `SKILLS` | Roots: `<project>/.agents/skills`, `<project>/.dsh/skills`, `~/.agents/skills`, `~/.dsh/skills`. Load with the skill tool. A skill that is not in the catalog is **optional**: use the inline guidance and say it was missing. |

## 3. Engine: Unity CLI

The CLI is `unity` (1.x). Check it first:

1. `unity --version`
2. `unity status --json` — which Editor has this project, its port, its PID, and whether the bridge answers.

Rules:

1. Exit code `12` means "no Editor answered" (`EDITOR_UNREACHABLE`). It does not mean "no project".
2. Reuse the open Editor. Never start a second one. `unity open` only when none is running; `unity close` to stop one.
3. Live Editor work needs the **Unity Pipeline package**. If the CLI says it is missing, propose `unity pipeline install --project-path .` **and ask first** — it changes the project.
4. `unity build`, `unity test`, and `unity run` drive the project without the open Editor's bridge.
5. Read the JSON envelope: `success`, `data`, `errors[].code`. Do not parse prose.

## 4. Engine: Roblox

1. **Rojo is mandatory** for `.luau` source (`default.project.json`).
2. `PLAYTEST`, `EDIT_ASSET`, and `TEST` need a **Roblox Studio MCP server** mounted in the harness. Check the tool catalog. If none is mounted, do the file work, ask the human to playtest, and report that the bridge is missing.

## 5. Model routes

| Seat | Default route |
| :--- | :--- |
| Tier 1 Director | Session model (main chat) |
| Tier 2 Lead | Session model (main chat) |
| Tier 2.5 Review | Session model, or a stronger route for hard reviews |
| Tier 3 Workers | `deepseek-account/deepseek-flash` (cheap), unless the slice needs more reasoning |

Routes must exist in the profile. Run `list_subagent_models` before pinning a route you have not used.

## 6. Known gaps

1. No token-free idle and wake: every worker turn costs tokens, so keep worker briefs tight.
2. No live board UI: the board is files (`BOARD`).
3. No per-worker working copies. Worktrees exist but are heavy, especially for Unity.
4. No automatic verifier: Tier 2 must spawn Tier 2.5 every time.
5. A `subagent` cannot talk to the human. Anything that needs a human answer goes through the main chat.

## 7. Tools that must be mounted

Required: `subagent` (and its controls), filesystem read/write/edit, shell, skill, goal, ask-user, jobs.

Optional: `subagent_fork`, `agent-team` + `tool-agent-team` (the task board), `workflow` (scripted fan-out for many slices).
