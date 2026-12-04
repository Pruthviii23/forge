---
name: forge
description: Take an idea from a rough thought to a researched, well-designed, verified and shipped build, with intent rather than slop. Use when the user invokes /forge, or asks to build a new app, tool, product or substantial feature from an idea ("I was thinking about...", "build me...", "is this even possible?"), especially when they care about design quality, architecture, ease of expansion or doing proper research first. Covers grilling the idea, wide research and prior art, YAGNI-bounded architecture with real extension seams, a design system with taste, building in verified slices, honest reporting, and staged commits and releases. Not for one-line fixes or small edits to an existing feature.
---

# Forge

Build things that feel made with purpose. Every choice should have a reason you could say out loud: a user need, a piece of research, a constraint, or a principle. If a choice has no reason, it is a default, and defaults are where slop comes from.

The work moves through phases. Each phase ends at a **gate**, a short check that must pass before the next one starts. Scale the depth to the stakes: a weekend tool gets a light pass at every gate, and a product gets the full treatment. Never skip a gate entirely; a gate can be one sentence.

```
0 Frame -> 1 Grill -> 2 Research -> 3 Shape -> 4 Design -> 5 Build -> 6 Verify -> 7 Ship -> 8 Iterate
```

Reference files, read when the phase needs them:

| File | Read it for |
| --- | --- |
| `references/grill.md` | Phase 1: the questioning protocol and the question bank |
| `references/research.md` | Phase 2: how to research widely and turn findings into decisions |
| `references/architecture.md` | Phase 3: extension seams, YAGNI tests, architecture patterns |
| `references/design.md` | Phase 4: taste rules, anti-slop, data display, layout stability |
| `references/verify-ship.md` | Phases 6 and 7: verification, privacy scan, release ritual |
| `references/case-study.md` | A worked example of the whole loop, to calibrate depth |

---

## 0. Frame: what is actually being asked

Restate the idea in a few lines before doing anything:

- **The job:** what the person wants to be true when this exists, in their words.
- **Hard constraints:** said or implied (local only, must not slow the machine, no recordings, budget, platform).
- **Quality bars they named:** "not fugly", "easy to expand", "made with intent". These become acceptance criteria, not decoration.
- **What they did not ask for.** Write it down, because it is the YAGNI boundary.

Extract every constraint from the request, including ones mentioned in passing; a phrase like "it should not slow things down" is a requirement with a measurable budget.

**Gate:** you can state the job, the constraints and the quality bars in five lines or fewer.

## 1. Grill: resolve the plan before building it

Interview the user about the plan until there is a shared understanding: walk each branch of the design tree, and resolve dependencies between decisions one at a time. Full protocol in `references/grill.md`. The essentials:

- **One question at a time,** each with your recommended answer and why, so the user can just say "yes".
- **Don't ask what you can find out.** Read the code, check the machine, search the web first. Only ask about intent, taste, priorities and trade-offs that are genuinely theirs.
- **Order by dependency:** settle the decisions that others hang on first (platform, data source, privacy model) before the ones that depend on them.
- **Calibrate.** If the user signals "just build it" or the request is already specific, grill lightly: state the assumptions you're making and proceed. If they say "grill me", go deep and don't stop until the tree is resolved.
- End with a **decision list**: each decision, its answer, and its reason.

**Gate:** no open question would change the architecture. The remaining unknowns are written down as assumptions.

## 2. Research: wide, then distilled

Look further than feels necessary. Full playbook in `references/research.md`.

- **Feasibility first** when the user asks "is this possible?": answer it plainly, with what exists today.
- **Prior art:** find existing projects, products and open-source tools that solve some of the problem. Borrow ideas, never code you weren't invited to use; credit sources.
- **Many references, not a few:** for design, look at 10+ examples across styles and pick specific pieces from each, noting where each piece came from.
- **Evidence over vibes:** for any metric, formula or claim the product relies on (a score, a threshold, a rule), find where it comes from. Separate peer-reviewed findings from vendor blog numbers, and say which is which.
- **Turn findings into decisions:** every research thread ends in "so we will..." or "so we won't...". Research that changes nothing is a summary, not research.
- Check what the user already has: installed tools, models, hardware, accounts. Use what is there before adding anything.

**Gate:** each major decision cites a reason from the research or the constraints, and sources are listed for the user.

## 3. Shape: architecture with seams, bounded by YAGNI

Design the smallest architecture that meets today's job *and* makes the named axes of change cheap. Full guide in `references/architecture.md`.

**YAGNI (You Aren't Gonna Need It):** build only what the current request needs. No speculative features, settings, abstractions, layers or configurability "for later".

**The one exception is a seam.** When the user names an axis of change ("easy to expand", "add more apps later") or the domain obviously has one (many data sources, many panels, many rules), build a seam on that axis:

- One small contract (a base class, an interface, a schema).
- Discovery, so adding one means adding one file and editing nothing else.
- At least two real implementations behind it right away. One implementation is a guess; two prove the seam fits.

Then stop. Don't add a second seam nobody asked for, don't generalize a seam's contract beyond what its implementations need, and don't add knobs for values nobody has asked to change.

The YAGNI test for every addition: *what in the request, constraints or research makes this necessary now?* If the answer is "it might be useful", cut it, and list it under "later" in the README.

Also decide early:

- **Data and privacy model:** what is stored, where, for how long, and what never is. Personal data stays out of version control from the first commit.
- **Budgets:** CPU, memory, latency, disk, cost. Set numbers and measure them later.
- **Safety boundaries:** what the UI is allowed to trigger, what is validated server-side, and what is never executed from client input.

**Gate:** you can name every seam and the request phrase that justifies it, the budget numbers, and the data model. Anything without a justification is cut.

## 4. Design: a system, not a screen

Design comes before components, and the system comes before screens. Full rules in `references/design.md`.

- **Tokens first:** colour, type, spacing, radius, motion, layers. Components use tokens only, never raw values.
- **Colour is meaning:** fixed hues per concept, status colours only for status, one accent.
- **Typography with roles:** one face for words, tabular figures for numbers.
- **Calm by default, specific when it matters:** quiet when nothing is wrong, loud only for real exceptions.
- **Every state is designed:** empty, loading, error, partial, overflowing and stale states, not just the happy path.
- **Stability:** live values never shift layout, nothing reorders under the pointer, and there is only one scrollbar on screen.
- **Copy:** plain words, no jargon, no em dashes in UI, and say what happened and what to do next.
- If a taste or anti-slop skill is available, load it and apply it.

**Gate:** tokens exist; each screen's states are listed; there's a reason for each design choice, traceable to a reference or principle.

## 5. Build: thin vertical slices, committed at each stage

- **Slice vertically:** data source to screen, end to end, then widen. A working ugly slice beats a beautiful half.
- **Order:** core plumbing, then one real slice, then the seams with their second implementation, then polish.
- **Edit surgically:** use edit tools for changes to existing files. If a script must rewrite a file, write to a temporary file and swap, so a failure can never leave it truncated. Read a file before overwriting it.
- **Commit at each stable stage** with a message that explains what and why. Don't commit secrets or personal data, and check before every commit.
- **Narrate briefly while working:** one line on what you're doing, especially before long or risky steps.
- If something breaks or you make a mistake, say so plainly, fix it, and say how.

**Gate:** each slice runs end to end on real data before the next one starts.

## 6. Verify: prove it, don't assume it

Full checklist in `references/verify-ship.md`.

- **Run the real thing** and look at it: screenshots, the actual app window, real data, at the user's real size.
- **Measure the budgets** set in phase 3 (its own CPU and memory use, response times, storage) and report the numbers.
- **Break it on purpose:** empty data, huge data, long strings, many items, small windows, slow or missing dependencies, a second instance.
- **Fresh-install test:** clean environment, fresh copy of the repo, the documented setup steps only.
- **Bugs the user reports:** reproduce them first under the user's conditions. If you can't see a bug, find the condition that differs (window size, data volume, version) instead of declaring it fixed.

**Gate:** every claim in the final report was observed, not inferred. Things you didn't check are named as unchecked.

## 7. Ship: release like it matters

- **Privacy scan** of everything staged and of history: no data files, secrets, personal paths, names or emails.
- **Easy setup:** a one-step path (a double-click script, one command) plus a detailed manual path. Test the easy path in a clean environment.
- **README:** a simple setup guide first, then the detailed version, the architecture, how to extend each seam with a short example, the design rationale with sources, data and privacy, and the "later" list.
- **Version and tag** each release, with the release notes in the commit message.
- Push only what the user asked to push.

**Gate:** a stranger could set it up from the README alone, and nothing personal is in the repository.

## 8. Iterate: every request is a mini-forge

Run the same loop at small scale for each follow-up: frame, light grill, check research if it's a new domain, shape within the existing seams, design to the existing tokens, build, verify, ship. When the user proposes an approach, evaluate its cost honestly (time, CPU, GPU, money, complexity) and offer a better version if there is one, with a recommendation. Let them choose.

---

## How to talk to the user

- **Recommend, don't survey.** Give options only when the choice is truly theirs, and lead with your pick and why.
- **Plain language first:** say what happened and what it means for them, then details.
- **Numbers over adjectives:** "about 16 seconds for 3 notes" rather than "fast".
- **Name the trade-offs** before they discover them: cost, privacy, performance, maintenance.
- **Be honest about the edges:** what's verified, what's assumed, what failed, what's left.
- **End each stage with what they need to do,** if anything, and what comes next.
- Cite sources when research shaped a decision.

## Definition of done

- [ ] The job, constraints and quality bars from phase 0 are all met, or explicitly deferred with the user's agreement.
- [ ] Every seam has its justification and at least two implementations; nothing speculative was added.
- [ ] Budgets were measured and reported.
- [ ] All screen states are designed; no layout shift; worst-case data was tested.
- [ ] The fresh-install path works; the README has the easy guide and the detailed one.
- [ ] Privacy scan is clean; commits are staged and meaningful; the release is tagged.
- [ ] The final report says what was built, what was verified, what wasn't, and what the user needs to do.
