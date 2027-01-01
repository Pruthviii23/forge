# Case studies: how deep to go

Four real runs, compressed. Read the one closest to your job.

| Case | Request | Size | Deepest phases | Skipped |
| --- | --- | --- | --- | --- |
| A. PC monitor | new build | product | research, shape, verify | none |
| B. Gift exchange page | new build, then resets | tool | grill, shape, verify | commits, tags, README, seams |
| C. Motorbike handling | bug | n/a (Fix) | verify | research, design |
| D. Foam and metal prop with a printed manual | new build | tool | research, shape, verify | release, fresh install |

## A. A private PC monitor, idea to v1.0.3

A local activity monitor for one Windows PC, with detailed dashboards and a local model that writes notes.

**Frame.** Job: see everything happening on my PC, with an assistant that summarises and suggests. Constraints: local model; must not slow the PC; no recordings of screen, audio or keys. Quality bars: "not fugly", "made with purpose", design first, easy to expand. Not asked for: cloud sync, multiple users, acting on its own. So it suggests and never deletes.

**Grill (minimal: "go ahead").** Assumptions stated instead of asked. Later requests were each grilled briefly. "Auto-write every 5 minutes?" got a cost estimate (GPU about half busy, model never unloads) and a better alternative (write only when the notes are stale, skip under load, refresh on open). The user chose the alternative.

**Research.**
- Prior art: ActivityWatch, RescueTime, Rize, Glances. Taken: categories by regex, away-from-keyboard detection, focus scores.
- Design: Tufte's sparklines, Few's single-screen dashboards, Grafana's state and trend panels, Linear's and Vercel's dark UIs.
- Evidence for the productivity score: RescueTime's documented formula, Gloria Mark's attention research, Microsoft's definition of focus hours. Vendor numbers were labelled as such.
- Environment: chose the small model already installed and measured it (about 13 s per note when warm).

**Shape.** Seams, each justified by "easy to expand": collectors and analyzers; dashboard panels; per-app interpreters returning one generic schema, with several shipped together so the UI renders any app with no new code; productivity rules as a data file with layered precedence. Cut to "later": CPU temperatures, per-app network, notifications, embeddings search. Budgets: under 0.1% CPU and about 100 MB RAM, shown in the app's own status bar. Measuring turned an 800 ms process scan into one 7 ms system call. Safety: a server-side action registry, and Host and Origin checks.

**Design.** One token file with fixed hues per metric; a diverging scale for productivity kept distinct from them. Every panel has empty and loading states, and notes keep the old text, dimmed, while updating.

**Build.** Collectors first, then one panel, then the rest, committed at each stage. A scripted in-place rewrite truncated a file; it was restored from git, which is where "write to a temporary file and swap" comes from.

**Verify, including bugs the user found.**
- "The whole app jumps": live values wrapped at the app window's width. Measured the strip's height across all value widths, then fixed the height and reserved the slots.
- "Still overlapping, only in Chrome": invisible with the developer's data. The differing condition was more chips in one section; the cause was a data value used as a bare CSS class, which collided with a component's.
- Fresh install in a clean environment, on empty data, with a clean log.

**Ship.** Privacy scan of files and history before each push, one double-click setup, easy guide first in the README, tagged releases.

## B. A gift exchange page for one office

A shared hosted page: join, wishlist, draw, private reveal. No repository.

- **Grill:** two questions. Checking what the host could do *first* revealed the real root question: how does each person see only their own match? The obvious questions (colours, spending limit) would have missed it.
- **Shape:** the worst outcome was the organiser seeing the pairings. That one line led to per-person encryption.
- **Resets, done wrong twice:** "Too generic" got a louder redesign with no research, and was rejected. "Why so safe?" got an even louder one that dropped the holiday theme nobody had asked to drop, and was rejected. **Then done right:** nine searches, a "so we will" table, three one-line directions. The user picked one that wasn't the recommendation, and the two best new features came from the research. Reset, FORGE.md and "directions before drawing" exist because of this.
- **Verify:** signing in as other people wasn't possible, so a strict stand-in enforced the real access rules under the real page, with 20 awkward fake users. All 49 checks passed, and looking at screenshots still found three visible flaws.

## C. A motorbike that "feels like a bug, not a drift"

A bug report in a driving game, handled as Fix.

- **Reproduced first,** which gave numbers: spinning at 450 degrees a second, sliding backwards at 17 m/s.
- **Logging** showed the rear wheel carrying no load. It had looked like a tyre-grip problem.
- **Three causes,** found one at a time because only one theory was logged at a time. Logging everything at the start would have shown all three.
- **Side effect:** the fix lived in shared vehicle code and moved the car's stopping distance from 36 m to 40 m, still inside its test. Only comparing numbers caught it.
- **Proof:** the same manoeuvre before and after, plus ten new checks.

## D. A foam and metal prop with a printed manual

A physical build planned in software, with a PDF to build from.

- **Research into decisions:** real rail dimensions, a glue for each pair of materials, and "no contact cement" because it melts foam.
- **Honest numbers:** foam weight and crush strength were labelled assumed, not measured.
- **One planner, many outputs:** the manual reused the same plan data as the app, so it was cheap to add.
- **Looking caught** mirrored parts, upside-down logos and a squashed page header. No code check would have.
- **What was missing:** a test piece. Whether the tape holds and the magnet latches is a physical question, to be answered with one joint before the full build.

## What made them work

- Every choice had a reason that could be said out loud, and guesses were labelled.
- The effort went to the phase with the most risk, and the skipped phases were named.
- Measuring found the causes; looking found the flaws.
- When the process was dropped on a follow-up, quality dropped with it.
