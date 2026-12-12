# Bundled skills

`templates/skills/` vendors two sets of optional skills. All are optional: `OPERATING_RULES.md` rule 13 tells an agent to continue with inline guidance when a skill is missing.

## mattpocock/skills

| Skill | Source path | Pin |
| :--- | :--- | :--- |
| `grill-me` | `skills/productivity/grill-me` | commit `8497ce4` |
| `grilling` | `skills/productivity/grilling` | commit `8497ce4` |
| `diagnosing-bugs` | `skills/engineering/diagnosing-bugs` | current `main` (2026-12) |

The pins match the `skills-lock.json` of the project these were first installed into.

The `agents/openai.yaml` files come from the same upstream source. DSH does not read them; they are kept so each skill directory stays identical to upstream.

License: MIT, Copyright (c) 2026 Matt Pocock. Full text in `LICENSE` beside this file.

## DietrichGebert/ponytail

| Skill | Source path | Pin |
| :--- | :--- | :--- |
| `ponytail` | `skills/ponytail/SKILL.md` | current `main` (fetched 2026-12-13) |
| `ponytail-review` | `skills/ponytail-review/SKILL.md` | current `main` (fetched 2026-12-13) |

Copied verbatim. License: MIT, Copyright (c) 2026 DietrichGebert. Full text in `LICENSE-ponytail` beside this file.

Who loads them:

1. `ponytail` — **Tier 3 workers** only, before writing code.
2. `ponytail-review` — **Tier 2.5 review** only, on the diff.
3. **Tier 1 and Tier 2 do not load either skill.** Rule 4 still applies to every seat as a principle.

## Installer behavior

`init-project.ps1` copies each skill into `<project>/.agents/skills/<name>` and **never overwrites** a skill that already exists. Use `-NoSkills` to skip the copy.
