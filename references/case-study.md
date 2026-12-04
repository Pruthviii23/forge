# Case study: a private PC monitor, idea to v1.0.3

A compressed record of a real forge run, to calibrate how deep each phase goes. The project: a local "Iron Man style" assistant that watches one Windows PC, shows detailed dashboards, and uses a local model for notes.

## 0. Frame
- **Job:** see everything happening on my PC, with an assistant that summarises and suggests.
- **Constraints:** local LLM; must not slow the PC; no recordings saved (no screen, audio or keys).
- **Quality bars:** "not fugly", "made with purpose", design first, easy to expand.
- **Not asked for:** cloud sync, multi-user, acting on its own. These became non-goals: it suggests and never deletes.

## 1. Grill (light: the user said "go ahead")
Assumptions were stated instead of asked: use the Ollama models already installed; a browser dashboard first; Windows-only APIs are fine. Later requests were each grilled briefly. "Auto-write every 5 minutes?" was answered with a cost estimate (GPU about half busy, model never unloads) and a better alternative (write only when the notes are stale, skip under load, refresh on open). The user chose the alternative.

## 2. Research
- **Feasibility and prior art:** ActivityWatch, RescueTime, Rize, Glances and others. Ideas taken: categories by regex, AFK detection, focus scores.
- **Design:** Tufte sparklines, Stephen Few's single-screen dashboards, Grafana's state vs trend panels, Linear and Vercel dark UIs, a taste skill's anti-slop rules.
- **Evidence for the productivity score:** RescueTime's documented time-weighted formula; Gloria Mark's attention research (about 47 seconds per screen, from UC sources); Microsoft Viva's definition of focus hours. Vendor numbers were labelled as such.
- **Environment:** checked installed models, CPU and GPU; chose the small model for speed and measured it (about 13 s per note when warm).

## 3. Shape
**Seams, each justified by "easy to expand":**
- collectors (data in) and analyzers (insight out), auto-discovered
- dashboard panels as modules
- lenses: per-app interpreters returning one generic schema. Browsers, an editor, an AI CLI and a generic fallback shipped together, so the UI renders any app with no new code
- productivity rules as a data file, with layered precedence (user choice > config > built-in rules > model > neutral)

**YAGNI cuts:** CPU temperatures, per-app network, notifications, embeddings search. All went into the README's "later" list.

**Budgets:** under 0.1% CPU and about 100 MB RAM, measured and shown in the app's own status bar. A slow process scan (800 ms) was replaced with one OS call (7 ms) once measured.

**Safety:** server-side action registry, so the UI can only launch registered ids; Host and Origin checks on the local server.

## 4. Design
OKLCH tokens with a graphite surface tint and fixed hues per metric; mono tabular numbers; motion of 120 to 200 ms. A diverging cool/grey/warm scale for productivity, kept distinct from the metric hues. Every panel has empty and loading states, and notes keep the old text, dimmed, while updating.

## 5. Build
Thin slices: collectors and the bus first, then one panel, then the rest. Committed at each stage. One near miss: a scripted in-place rewrite truncated a file. It was restored from git and redone with the edit tool, which is where the "write to temp and swap" rule comes from.

## 6. Verify, including bugs the user found
- **"The whole app jumps":** live values wrapped to a second line at the app window's width. Measured strip height across all value widths, then fixed it with nowrap, fixed heights, reserved slots and container-scaled type. Verified that the height stays constant.
- **"Two scrollbars overlapping text":** the document and the drawer both scrolled. The fix: the shell scrolls, overlays cover it, and a gutter is reserved.
- **"Still overlapping, only in Chrome":** not visible with the developer's data. Found the differing condition (more chips in one section) and the cause (a data value used as a bare CSS class, `chips`, which collided with a component class). Stress-tested with nine long chips.
- **Fresh install:** a clean virtualenv and a copy of the tracked files; setup script, then the app on a spare port; endpoints checked on empty data, log clean.

## 7. Ship
- A privacy scan of staged files and the full history before each push.
- `setup.cmd` for one double-click setup.
- A README with the easy guide first and the detailed guide second.
- Tagged releases v1.0.0 to v1.0.3, with commit messages as release notes.

## What made it work
- Every design and logic choice had a cited reason.
- Seams only where expansion was asked for, each with several real implementations.
- Measured, not assumed: budgets, layout and fresh installs.
- Honest reporting, including the mistakes and how they were fixed.
- Each follow-up request got the same loop at small scale.
