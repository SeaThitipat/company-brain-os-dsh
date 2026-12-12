# Company Brain OS — harness-neutral edition

Portable, project-agnostic multi-agent operating system (`Brain~/`) for **Web**, **Game (`Roblox` & `Unity`)**, **Hardware/MCU**, and **Research** projects.

This edition is built for **open-source agent harnesses**. The rules never name a product, a model, or a tool. One small **harness binding** maps the operations to the harness you actually use.

| Harness | Binding file | Status |
| :--- | :--- | :--- |
| **DeepSeek Harness (DSH)** | `harness/dsh.md` | `stable` |
| **opencode** | `harness/opencode.md` | `preview` — placeholders only |

> Looking for the Google Antigravity edition? It lives, unchanged, at [SeaThitipat/company-brain-os](https://github.com/SeaThitipat/company-brain-os).

## What you get

- **Company Core (`00_Company_Rules/` + `Playbooks/`):** the reusable **Tier 1–3** hierarchy (`Director -> Lead -> Swarm Workers + Tier 2.5 Review -> Tier 1 chat summary`), SOPs, and plug-in department playbooks.
- **Harness binding (`00_Company_Rules/HARNESS.md`):** the installed copy of `harness/<name>.md`. It is the only file that names tools, models, and commands.
- **Project Cartridge (`01_Project/`):** project overview, stack adapter (`PROJECT_STACK.md`), and enabled departments.
- **Memory, Logs & QA (`04_Logs/`, `05_Diagrams/`, `06_Tools/`):** dated progress and study logs, diagrams, and portable Playwright + axe visual QA for Web/App UI projects.

## Quick start (Windows PowerShell)

Run this inside the **project folder** where you want `Brain~/` installed:

```powershell
# 1. Clone this repo somewhere temporary
git clone --depth 1 https://github.com/SeaThitipat/company-brain-os-dsh.git _tmp_brain

# 2. Install the cartridge (choose -Type and -Harness)
#    -Type:    web | game-roblox | game-unity | mcu | research | all
#    -Harness: dsh | opencode
powershell -ExecutionPolicy Bypass -File _tmp_brain/scripts/init-project.ps1 -Type game-unity -Harness dsh -Target .

# 3. Remove the temporary clone
Remove-Item -Recurse -Force _tmp_brain
```

The installer:

1. Copies `Brain~/` into `<current-dir>\Brain~`.
2. Prunes playbooks, department templates, and tools that do not apply to `-Type`.
3. Installs `harness/<name>.md` as `Brain~/00_Company_Rules/HARNESS.md`.
4. Writes a small root `AGENTS.md` shim so the harness auto-loads the protocol. An existing `AGENTS.md` that this installer did not write is **left unchanged**.
5. Copies the bundled optional skills into `<current-dir>\.agents\skills\` and never overwrites an existing skill.
6. Runs `scripts/check-harness.ps1` and stops on any missing operation or leftover harness-specific text.

Useful switches:

| Switch | Meaning |
| :--- | :--- |
| `-UpdateCore` | Sync `AGENTS.md`, `00_Company_Rules/`, `06_Tools/`, and `HARNESS.md` into an existing install. Keeps `01_Project/`, `02_Tasks/`, `03_Reports/`, `04_Logs/`, `05_Diagrams/`. |
| `-NoRootShim` | Do not write the root `AGENTS.md`. |
| `-NoSkills` | Do not copy the bundled optional skills. |
| `-AllowPreview` | Install a `preview` harness. |
| `-SkipCheck` | Skip the harness check (not recommended). |

## Syncing core updates

```powershell
git clone --depth 1 https://github.com/SeaThitipat/company-brain-os-dsh.git _tmp_brain
powershell -ExecutionPolicy Bypass -File _tmp_brain/scripts/init-project.ps1 -Type game-unity -Harness dsh -Target . -UpdateCore
Remove-Item -Recurse -Force _tmp_brain
```

## Structure

```
Brain~/
  AGENTS.md                    neutral boot protocol
  00_Company_Rules/
    OPERATING_RULES.md         rules 1–13
    EMPLOYEE_ROSTER.md         seats and requirements
    DIRECTOR_ROLE.md           Tier 1
    LEAD_ROLE.md               Tier 2
    REVIEWER_ROLE.md           Tier 2.5
    WORKER_ROLE.md             Tier 3
    TEMPLATES.md               ticket / report / study-log templates
    Playbooks/                 domain playbooks (art, UI, engines, research, MCU)
  01_Project/                  project cartridge
  02_Tasks/ 03_Reports/ 04_Logs/ 05_Diagrams/ 06_Tools/
harness/
  dsh.md  opencode.md  README.md
templates/
  root-AGENTS.md             root shim written by the installer
  skills/                    bundled optional skills + LICENSE + ATTRIBUTION
scripts/
  init-project.ps1  check-harness.ps1
```

## How harness bindings work

Rules and playbooks call **operations**. `HARNESS.md` maps each one to the real tool, model, or command.

| Operation | Meaning |
| :--- | :--- |
| `SPAWN_WORKER` | Start one parallel worker for one slice |
| `SPAWN_REVIEWER` | Start the independent Tier 2.5 reviewer |
| `BOARD` | Where tickets and results live |
| `WORKSPACE` | The folder model and the file-ownership rule |
| `CHECKPOINT` | The pre-Auto rollback point |
| `COMPILE` | Compile the project and read real errors |
| `TEST` | Run the automated tests |
| `PLAYTEST` | Run the game and inspect behavior |
| `EDIT_ASSET` | Edit scenes, prefabs, or assets safely |
| `HUMAN_GATE` | The 3-Concept Visual Gate with the human |
| `GOAL` | The long unattended run |
| `SKILLS` | Skill discovery and the optional-skill rule |

If an operation is missing, the agent **stops and reports** instead of guessing a tool name.

### Add a harness

1. Copy `harness/opencode.md` to `harness/<name>.md`.
2. Replace every `UNKNOWN` value. Fill all 12 operations.
3. Add `<name>` to the `ValidateSet` of `-Harness` in `scripts/init-project.ps1`.
4. Run `scripts/check-harness.ps1 -Harness <name>` until it passes.
5. Install into a throwaway folder, read one rule file as the agent would, then set `status: stable`.

## Enabled department playbooks

| Playbook | Use when |
| :--- | :--- |
| `ART_DIRECTION_PLAYBOOK.md` | Defining theme, mood, palette, typography, and liveliness dials |
| `DESIGN_UI_PLAYBOOK.md` | Web/App UI work — the 3-Concept Visual Gate, design tokens, and Playwright + axe QA |
| `GAME_ROBLOX_PLAYBOOK.md` | Roblox games — Rojo, server-authoritative security, `--!strict`, DataStore, UI gate |
| `GAME_UNITY_PLAYBOOK.md` | Unity games — `Indie` vs `Jam` mode, zero-GC hot paths, engine gates, UI gate |
| `RESEARCH_PLAYBOOK.md` | Market, technical, or academic research with citation rules |
| `HARDWARE_MCU_PLAYBOOK.md` | Embedded firmware, pin maps, and hardware verification |

## Execution modes

- **`Active`** (interactive co-dev): the human and the agent work together. The `HUMAN_GATE` is mandatory for every UI/HUD change, plus fast human playtest loops.
- **`Auto`** (full auto / overnight / `GOAL`):
  1. `CHECKPOINT` first (non-negotiable).
  2. Bypass the interactive UI gate using `Art_Direction.md` plus the anti-slop rules.
  3. **Parallel code, serial engine:** workers edit pure code in parallel; Tier 2 runs every live editor operation in one serial queue.
  4. End with `03_Reports/MORNING_REPORT.md` and a Tier 1 chat summary plus a `04_Logs/` study entry.

## Verify the repo itself

```powershell
powershell -ExecutionPolicy Bypass -File scripts/check-harness.ps1
```

It fails if:

1. A harness binding is missing one of the 12 operations.
2. The neutral core (`Brain~/`) leaks a harness-specific string (a product name, a model ID, an MCP tool name, or a workspace mode).

Run it before every push. That check is what keeps future edits from breaking one harness while fixing another.

## Credit

Original concept and Antigravity edition: [SeaThitipat/company-brain-os](https://github.com/SeaThitipat/company-brain-os).

Bundled optional skills:

1. `grill-me`, `grilling`, `diagnosing-bugs` — [mattpocock/skills](https://github.com/mattpocock/skills), MIT License, Copyright (c) 2026 Matt Pocock. See `templates/skills/LICENSE`.
2. `ponytail`, `ponytail-review` — [DietrichGebert/ponytail](https://github.com/DietrichGebert/ponytail), MIT License, Copyright (c) 2026 DietrichGebert. See `templates/skills/LICENSE-ponytail`.

Attribution for both sets: `templates/skills/ATTRIBUTION.md`. Rule 4 (Ponytail first) applies to every seat; the skills load only for Tier 3 workers and Tier 2.5 review.
