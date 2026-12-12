# Playbook: Design & UI (`Design_UI`)

> Project-agnostic, framework-agnostic workflow for **zero-slop, professional UI** where the **user controls Theme & Feeling** and approves visual concepts before production.
>
> Named skills (`ui-ux-pro-max`, `modern-web-guidance`, `antislop` suite) are optional. If one is not in your catalog, use the inline rules in this playbook and say the skill was missing.

---

## Hard Gate Rule (`Active` vs `Auto`)
- **`Active` Mode (Interactive Co-Dev):** **EVERY UI task (small or large) MUST complete Step 3 (`HUMAN_GATE` + user approval) BEFORE Tier 3 production workers begin.** *(Only skip if the human explicitly waives it in chat.)*
- **`Auto` Mode (`Full Bypass in Auto`):** Run `CHECKPOINT` first (`OPERATING_RULES.md` #12), then bypass the interactive Step 3 pause — generate UI directly from `Art_Direction.md` plus the anti-slop rules, and verify every viewport and theme via Step 6 plus Tier 2.5 Review.

---

## Architecture: 3 Decoupled Layers (No Framework Lock-In)
1. **Layer 1 — Universal Token Core (`tokens.json` / `tokens.css`):**
   - Store semantic CSS Custom Properties (`--color-surface`, `--color-surface-elevated`, `--color-ink`, `--color-ink-muted`, `--color-accent`, `--color-border`, `--radius-card`, `--motion-duration`) scoped via `[data-theme="..."]` and `[data-feeling="calm|balanced|bold"]`.
   - Use **Style Dictionary** when sharing tokens across Web + Mobile/Native.
2. **Layer 2 — Stack Adapter (`01_Project/PROJECT_STACK.md`):**
   - **React + CSS Modules / Vanilla CSS:** import `tokens.css` and consume `var(--...)` directly.
   - **React + Styled-Components / Emotion:** map `tokens.json` -> `tokens.ts` into `<ThemeProvider>`.
   - **Tailwind v4:** map `tokens.css` variables inside `@theme`.
   - **Vue / Svelte / Astro / HTML:** import `tokens.css` globally and consume `var(--...)` in `<style scoped>` or standard CSS.
   - **Headless Accessible Primitives:** Radix UI / React Aria / Base UI (React), Reka UI (Vue), Bits UI (Svelte), or native `<dialog>` / `popover` (HTML).
3. **Layer 3 — Framework-Agnostic Skills & QA:**
   - `ui-ux-pro-max` (`--stack` matching `PROJECT_STACK.md`), `modern-web-guidance`, `antislop` suite, `contrast-check.py` (run with `python` on Windows), Playwright + `@axe-core/playwright`.

---

## 6-Step Execution Workflow

### Step 1 — User Theme, Feeling & Stack Check
1. Read `01_Project/Departments/Art_Direction.md`, `01_Project/Departments/Design_UI.md`, and `01_Project/PROJECT_STACK.md`.
2. If Theme or Feeling (`ENERGY/RHYTHM/MOTION`) is missing, ask the user first (`antislop` `R-37`).

### Step 2 — Design Intelligence & Pre-Filter
1. Run `ui-ux-pro-max` (`search.py --design-system --persist` / `--page`) scoped to `PROJECT_STACK.md` to scaffold `MASTER.md` + `pages/<screen>.md` UX/chart/layout rules.
2. **User Sovereignty Override:** Lock `Art_Direction.md` palette, fonts, and dials into `MASTER.md` so generic defaults never overwrite user taste.
3. **Pre-Code `antislop` Audit:** Strip template clichés (`R-05`), cap palette (`R-29`), and verify contrast ratios via `contrast-check.py` (`>= 4.5:1` text, `>= 3:1` UI controls).

### Step 3 — Mandatory 3-Concept Visual Critique Loop (Hybrid B -> A)
*Do NOT start Production coding until the user explicitly approves a final concept PNG.*

1. **Stage 3.1 — Mood Discovery (Hybrid B, ONLY when user cannot picture the look/feel yet):**
   - Use the reference libraries in `01_Project/Departments/Design_UI.md` (and a screen-reference MCP, if one is mounted) for real-world benchmarks. Make **3 distinct mood visuals**.
   - User points to the mood they like -> extract palette, typography, and dials into `Art_Direction.md` and `tokens.css`.
2. **Stage 3.2 — 3 Live HTML/CSS Prototypes + Playwright PNGs (Core Loop A):**
   - Build 3 lightweight HTML/CSS concept screens using the locked tokens and capture PNGs (`concept-1.png`, `concept-2.png`, `concept-3.png` in `.visual-review/concepts/`) with **`① ② ③` visual callout markers** on key areas.
   - **Anti-Fixation Rule (Round 1 Orthogonal Divergence):** The 3 concepts MUST have distinct layouts:
     - **Concept 1 (Familiar / Safe):** Clear, ergonomic standard structure.
     - **Concept 2 (Focused / Minimal):** Stripped-down, single primary focal point.
     - **Concept 3 (Wildcard / Creative):** Intentionally unconventional composition to break AI & human anchoring.
3. **Non-Designer Visual Diagnostic Turn (Show, Don't Explain):**
   - Never ask bare design jargon (`Visual Hierarchy`, `Whitespace`, `Elevation`). Whenever asking for feedback or explaining a flaw:
     - Reference **`① ② ③` callouts** directly on the chosen PNG, AND
     - Show **Pairwise A-vs-B examples** or an interactive **`generative_ui` micro-sandbox** (e.g., toggle `Dense <-> Airy`, `Flat <-> Layered`, `Calm <-> Bold`), AND
     - Let the user answer via `ask_question` multiple-choice options (max 4–5 items/round).
   - Support **Component Recombination** (e.g., *"keep Concept 1 body, take Concept 2 header"*).
4. **Decision Lock & Anti-Slop Translation (Coarse -> Fine):**
   - Before generating the next 3 variations, write a **Decision Lock (`Keep` vs `Change`)** so liked elements do not drift.
   - **Anti-Slop Guardrail:** If the user asks for *"more pop"* or says it looks *"bland"*, translate that into structural craft (typographic contrast, focal point, whitespace) rather than adding banned slop (`glow`, `rainbow gradients`, `clutter`).
   - Converge cleanly: **Round 1 (Layout) -> Round 2 (Color/Type) -> Round 3 (Micro-details)**, always offering a *Wildcard Escape Hatch* if needed.
   - Save the final user-approved screenshot as `.visual-review/concepts/approved-concept.png`.

### Step 4 — Lock Shared Tokens & Primitives (Before Workers)
1. Lock `tokens.json` / `tokens.css` (`[data-theme]`, `[data-feeling]`), shared TypeScript contracts, and headless accessible primitives.
2. **Worker Rule:** Zero hardcoded hex values or arbitrary pixel hacks in components.

### Step 5 — Parallel Production Build
1. Tier 3 workers (`SPAWN_WORKER` + `WORKSPACE`) implement non-overlapping slices from `02_Tasks/CURRENT_TASK.md`.
2. Every UI worker MUST:
   - Run `modern-web-guidance` first for HTML/CSS/DOM/dialog/form tasks (if installed).
   - Build with the anti-slop rules (`antislop` suite if installed, otherwise the inline quality gate in `01_Project/Departments/Design_UI.md`).
   - Include real Empty / Loading / Error states (`R-27`), keyboard accessibility (`R-32`), `>= 44px` tap targets, and zero fake data (`R-17`, `R-18`, `R-36`, `R-38`).

### Step 6 — Automated + Vision QA Gate
1. Coordinator runs build/typecheck/lint/tests + Playwright & `@axe-core/playwright` across all configured viewports and themes.
2. Tier 2.5 Review Agent inspects every rendered PNG against `.visual-review/concepts/approved-concept.png`, `Art_Direction.md`, and `antislop` (`R-01..R-40`), rejecting back to Dev until `APPROVE (BOTH YES)`.
