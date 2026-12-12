# Playbook: Art Direction (`Art_Direction`)

> Use this playbook for **Web**, **App**, or **Game** projects that need a consistent visual identity, mood, and feeling.

## Mission
Protect the user's chosen **Theme & Feeling**. AI agents operationalize the user's taste into concrete visual rules—they never overwrite it with generic defaults.

## What `01_Project/Departments/Art_Direction.md` Must Define
1. **Product Identity & Tone:** 1–2 lines describing what the product feels like (e.g., *Warm Paper Editorial*, *Tactile Retro Handheld*, *Calm Clinical Precision*).
2. **Theme Presets (`data-theme`):**
   - Core palette: **2–3 core colors + 1 accent** (anti-slop rule R-29) plus neutral surfaces and inks.
   - Contrast targets: `>= 4.5:1` normal text, `>= 3:1` large text and UI borders (run `contrast-check.py` when available).
3. **Typography Voice:** Display/Headings, Body/UI, and Mono/Numeric font roles (with exact reasons why they fit the mood).
4. **Liveliness & Feeling Dials (`data-feeling`, aligns with the anti-slop Part 3 guidance):**
   - `ENERGY` (`1` Calm | `2` Balanced | `3` Bold)
   - `RHYTHM` (`1` Uniform | `2` Balanced Breaks | `3` Asymmetric / Varied)
   - `MOTION` (`1` Subtle Hover | `2` Transitions / Reveals | `3` Choreographed; always respect `prefers-reduced-motion`)
5. **Visual Boundaries (Allowed vs. Forbidden):** Explicitly list what belongs ONLY on specific screens/scenes (e.g., *hero accent only on Screen 2*) and what is banned (e.g., *no raw unicode emojis in UI, no generic neon gradients*).

## Handoff
- For **Web / App UI**, `Art_Direction.md` feeds directly into `DESIGN_UI_PLAYBOOK.md` and `tokens.css` / `tokens.json`.
- For **Game Projects**, `Art_Direction.md` governs sprites, environments, shaders, lighting, HUD style, and VFX.
