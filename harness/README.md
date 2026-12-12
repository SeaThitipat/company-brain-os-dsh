# Harness bindings

`Brain~/` is harness-neutral. It names **operations** (`SPAWN_WORKER`, `CHECKPOINT`, `COMPILE`, …) but never a product, a model ID, or a tool name.

Each `harness/<name>.md` file binds the 12 operations to one agent harness. `init-project.ps1 -Harness <name>` installs the chosen file as

```
Brain~/00_Company_Rules/HARNESS.md
```

## Status

| File | Harness | Status |
| :--- | :--- | :--- |
| `dsh.md` | DeepSeek Harness (DSH) | `stable` |
| `opencode.md` | opencode | `preview` — placeholders only |

A `preview` file is refused at install time unless `-AllowPreview` is passed.

## Add a new harness

1. Copy `opencode.md` to `harness/<name>.md`.
2. Fill every section. Replace every `UNKNOWN` value.
3. Add `<name>` to the `ValidateSet` of `-Harness` in `scripts/init-project.ps1`.
4. Run `scripts/check-harness.ps1 -Harness <name>`. It fails until all 12 operations exist.
5. Install into a throwaway folder and read one rule file as the agent would:

```powershell
powershell -ExecutionPolicy Bypass -File scripts/init-project.ps1 -Type game-unity -Harness <name> -Target C:\tmp\brain-test
```

6. Set `status: stable` only after step 5 passes.

## Rules for a good binding

1. **One place.** Tool names, model IDs, slash commands, and file paths belong here and nowhere else.
2. **Copy-paste ready.** Write the exact command or tool call, not a description of it.
3. **Name the failure.** State what the harness cannot do (the `Known gaps` section), so a rule can degrade instead of guessing.
4. **No secrets.** Never put tokens, keys, or private paths in a binding file.
