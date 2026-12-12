# Department: Design & UI (`Design_UI`)

> Governed by `00_Company_Rules/Playbooks/DESIGN_UI_PLAYBOOK.md`.
> **Mandatory Hard Gate:** Every UI task MUST clear the `HUMAN_GATE` (3-Concept Visual Gate + user approval) before Tier 3 production workers begin.

## 1. Design Contract Status
- **Approved Concept PNG:** `<.visual-review/concepts/approved-concept.png or Pending>`
- **Design System Spec (`ui-ux-pro-max`):** `<design-system/MASTER.md or N/A>`
- **Decision Lock (`Keep / Change`):** `<Updated during Step 3 critique rounds>`

## 2. Reference Libraries (Consult Before Concepts)
- **Layouts:** https://www.snapblocks.site/ | https://bencho.dev/ | https://styles.refero.design/ | https://land-book.com/
- **Navbars, CTAs & Footers:** https://www.navbar.gallery/ | https://www.cta.gallery/ | https://www.footer.design/
- **Real Production Flows:** a screen-reference MCP (for example `mobbin`), only if it is mounted

## 3. Project UI Quality Gate (`antislop` IDs are from the optional skill; the rules below stand alone)
1. Consume semantic tokens from `01_Project/PROJECT_STACK.md` ONLY (zero hardcoded hex/spacing in components).
2. Real **Empty**, **Loading**, and **Error** states on every data-driven screen (`R-27`).
3. Zero fake stats, fake testimonials, or unverified claims (`R-17`, `R-18`, `R-36`, `R-38`).
4. Normal text `>= 4.5:1` contrast, full keyboard navigation (`Tab`, `Enter`, `Space`, `Escape`), `>= 44px` tap targets, and `0` horizontal overflow across configured viewports.
