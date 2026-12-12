---
harness: opencode
name: opencode
status: preview
requires: unknown — research before install
---

# Harness binding: opencode (PREVIEW)

**Do not install this yet.** The values below are placeholders. `init-project.ps1` refuses a `preview` harness unless `-AllowPreview` is passed, and the rule files will not behave correctly until this file is complete.

## Facts still to find

1. How a session spawns a subagent or worker, and whether it can pick a model per child.
2. Whether children share the workspace or get a copy, and whether `cwd` is supported.
3. Skill discovery roots and the skill file format.
4. MCP support, and how a mounted MCP server appears to the agent.
5. How to store a durable task board (built-in, or files only).
6. Model names and how to route a worker to a cheaper model.
7. Which project instruction file is auto-loaded (`AGENTS.md`?), and from which folder.
8. How `Auto` mode is triggered (a goal loop, a script, or a single long run).

## 1. Seats

| Seat | How it runs in opencode |
| :--- | :--- |
| Tier 1 Director | UNKNOWN — research needed |
| Tier 2 Lead | UNKNOWN — research needed |
| Tier 2.5 Review | UNKNOWN — research needed |
| Tier 3 Workers | UNKNOWN — research needed |

## 2. Operations

| Operation | opencode binding |
| :--- | :--- |
| `SPAWN_WORKER` | UNKNOWN — research needed |
| `SPAWN_REVIEWER` | UNKNOWN — research needed |
| `BOARD` | UNKNOWN — research needed |
| `WORKSPACE` | UNKNOWN — research needed |
| `CHECKPOINT` | UNKNOWN — research needed |
| `COMPILE` | UNKNOWN — research needed |
| `TEST` | UNKNOWN — research needed |
| `PLAYTEST` | UNKNOWN — research needed |
| `EDIT_ASSET` | UNKNOWN — research needed |
| `HUMAN_GATE` | UNKNOWN — research needed |
| `GOAL` | UNKNOWN — research needed |
| `SKILLS` | UNKNOWN — research needed |

## 3. Engine commands

UNKNOWN — research needed.

## 4. Model routes

| Seat | Default route |
| :--- | :--- |
| Tier 1 Director | UNKNOWN |
| Tier 2 Lead | UNKNOWN |
| Tier 2.5 Review | UNKNOWN |
| Tier 3 Workers | UNKNOWN |

## 5. Known gaps

UNKNOWN — research needed.
