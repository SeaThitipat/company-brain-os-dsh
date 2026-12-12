# Bundled skills

`templates/skills/` vendors three optional skills from [mattpocock/skills](https://github.com/mattpocock/skills). They are **optional**: `OPERATING_RULES.md` rule 13 tells an agent to continue with inline guidance when a skill is missing.

| Skill | Source path | Pin |
| :--- | :--- | :--- |
| `grill-me` | `skills/productivity/grill-me` | commit `8497ce4` |
| `grilling` | `skills/productivity/grilling` | commit `8497ce4` |
| `diagnosing-bugs` | `skills/engineering/diagnosing-bugs` | current `main` (2026-12) |

The pins above match the `skills-lock.json` of the project these were first installed into.

The `agents/openai.yaml` files come from the same upstream source. DSH does not read them; they are kept so each skill directory stays identical to upstream.

## License

MIT License, Copyright (c) 2026 Matt Pocock. The full text is in `LICENSE` beside this file. Every copy of these skills must keep that license and this attribution.

## Installer behavior

`init-project.ps1` copies each skill into `<project>/.agents/skills/<name>` and **never overwrites** a skill that already exists. Use `-NoSkills` to skip the copy.
