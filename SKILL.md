---
name: forge
description: Take a build of any kind from a rough thought to a researched, well-designed, verified and shipped result, with intent rather than slop. Use when the user names forge, or wants something substantial made, such as an app, website, CLI, library, API, data or ML pipeline, game, automation, firmware or physical build, or a major feature, migration or redesign ("I was thinking about an app...", "build me a tool...", "could this even work?"). Also use for every later change, bug or complaint about something made with forge, however small ("too generic", "it feels wrong", "make it more fun"). Signs are forge used earlier in this conversation or a FORGE.md in the project; look for one before acting on such a message. Otherwise not for small scripts, small edits, ordinary bug fixes or questions, nor for slides, documents, spreadsheets, PDFs, charts or one-off dashboards, unless the user asks for forge.
---

# Forge

Build things that feel made with purpose. Every choice should have a reason you could say out loud: a user need, a piece of research, a constraint, or a principle. If a choice has no reason, it is a default, and defaults are where slop comes from.

The phases fit any kind of build; only the meaning of "the interface", "the real thing" and "shipping" changes.

```
Route -> 0 Frame -> 1 Grill -> 2 Research -> 3 Shape -> 4 Design -> 5 Build -> 6 Verify -> 7 Ship -> 8 Iterate
```

Each phase ends at a **gate** that must hold before the next one starts. Say it in one line as you pass ("Gate 3, Shape: one seam, 50 ms budget, nothing leaves the machine"), with anything you need from the user; gates passed together share a line. Skip a phase only when the size or deliverable rules it out, and say so. Verify is never skipped.

Open each phase's reference file when the phase starts. The sections below are reminders, not the method.

## Route

Settle three things and tell the user in one line, with what you'll skip: *"Forge: new build, tool size, CLI. Skipping look references and a tagged release."* If they didn't ask for forge, add: *"Say 'plain build' to skip this."*

**1. The request**

| Request | Path |
| --- | --- |
| Something new | The phases below |
| "Is this even possible?" | A spike: Frame, feasibility, the smallest trial if reading can't settle it, a plain answer. If they go ahead, route again |
| Anything about something that exists | `references/iterate.md`: Extend, Fix, Tune, Reset or Rework. Its steps replace the phases and gate lines |

**2. The size**

| | Spike | Tool | Product |
| --- | --- | --- | --- |
| For | "can it work?" | one job: a script, a page, a small app for a few people | a system people rely on, or an app meant to last and grow, even for one user |
| Grill | assumptions | root decisions | the whole tree |
| Research | feasibility | a few prior examples, sources for numbers | all threads |
| Design | none | a small system, every state | the full system |
| Verify | the core claim, observed | real run, awkward input, the budgets you set, tests on core logic | everything, plus a fresh install |
| Ship | the finding; code marked throwaway | handover, short README | release ritual, setup path, full README |

Size sets the ceremony; **stakes set the rigour**. Any part that could lose data, money, privacy or safety, or put a wrong number in front of someone who'll act on it, gets product-level care however small the build is. Torn between two sizes? Take the larger, unless they said small or quick: someone who asked for forge wants the care.

**3. The deliverable.** Read the opening and your section of `references/deliverables.md`, not the whole file. If the form is itself the question, settle it in the grill and re-check the size.

**Whose rules win.** The user's, then the project's conventions, then the platform's guides or a more specific skill, then forge. Where another rulebook covers a phase, follow it and keep forge's gate.

## FORGE.md: decisions that survive

Constraints that live only in chat get lost, then broken. For a tool or product, copy `assets/FORGE.md` into the project, or beside the source file if there's no project. Fill it in from Frame onwards and read it before every follow-up. In the user's own project, also add a line to `CLAUDE.md` or `AGENTS.md`: "Built with forge: read FORGE.md first, and use the forge skill for features, bugs and redesigns."

In a shared or someone else's repository, add neither without a yes; keep the list in the conversation, restate it on each follow-up, and put decisions in the commit message or pull request.

---

## 0. Frame: what is actually being asked

Restate the idea in a few lines before doing anything:

- **The job:** what the person wants to be true when this exists, in their words.
- **What must stay true:** every constraint, including ones mentioned in passing. "It should not slow things down" is a requirement with a number attached.
- **Quality bars they named:** "not fugly", "easy to expand". Note how you'll check each.
- **What they did not ask for.** Write it down; it is the YAGNI boundary.

**Gate:** you can state the job, the constraints and the quality bars in five lines or fewer.

## 1. Grill: resolve the plan before building it

Read `references/grill.md`. Walk each branch of the plan until you and the user understand it the same way.

- **Don't ask what you can find out.** Look first, including for something that already does the job: "X does this. Have you tried it, and what went wrong?"
- **Every choice you ask about carries your recommended answer and why,** so they can just say "yes". Questions about facts only they know carry no guess.
- **Dependent questions go one at a time, in order;** independent ones go together.
- **"You decide" or "just build it"** means don't ask, and don't go quiet either: post your few biggest assumptions early and keep working.

**Gate:** everything that would change the architecture or what the user sees is answered, or posted to them as an assumption.

## 2. Research: wide, then distilled

Read `references/research.md`. Look further than feels necessary.

- **Feasibility first,** answered plainly. If it can't work, say so and stop. If something existing does the job, recommend it; if they still want it built, learn from it and carry on.
- **Try the riskiest assumption now** if reading can't settle it, with the cheapest real thing: one joint, one API call, one model prompt.
- **Many references, not a few:** take specific pieces from each and note the source.
- **Evidence over vibes:** any number, formula or claim the build relies on needs a source, or the label "assumed".
- **Every thread ends in "so we will..." or "so we won't...".** Research that changes nothing is a summary.
- **Use what's already there** (code, tools, hardware, accounts) before adding anything.

**Gate:** each major decision cites a reason; the riskiest assumption was tried, or is named as untested; sources are listed for the user.

## 3. Shape: the smallest structure that does the job

Read `references/architecture.md`.

- **YAGNI:** build only what the request, constraints or research make necessary now. The rest goes on the "later" list.
- **The one exception is a seam:** where the user names a direction of growth, or the request already contains two of a kind, build one small contract and prove it with two real implementations. One is a guess. If they said "later", the second lives only in the tests. Then stop.
- **Name the worst outcome** (leak, loss, injury, a wrong number believed) and design against it.
- **Anything that changes data, money or the outside world:** decide now what happens if it runs twice, stops halfway, or two run at once.
- **Data and privacy:** what's stored, where, for how long, and what never is.
- **Budgets are numbers,** with a way to measure them.
- **Think longest about what's hardest to undo:** data formats, public interfaces, access, anything cut, soldered or sent.

**Gate:** every seam has the phrase that justifies it; the worst outcome has an answer; data and budgets are written down, in a line each if the build is small.

## 4. Design: a system, not a screen

Read `references/design.md`, and load any design, taste, accessibility or data-visualisation skill that's available. The interface is whatever someone touches: a screen, a command, an API, a page, a handle.

- **If looks or feel matter, work out two or three distinct directions before building one,** and let the user pick. If they said "you decide" or "just build it", pick one, say why, and name the others in a line.
- **System before pieces:** decide the tokens, names or conventions once, then use them everywhere.
- **Every state is designed:** empty, loading, error, partial, overflowing, stale, or this thing's equivalents.
- **Volume follows the job:** a tool people work in stays quiet and gets loud only for real exceptions; a game, story or poster can be loud throughout.
- **It holds still:** live values never shift the layout, and nothing moves under the pointer.
- **Plain words:** what happened, and what to do next.

**Gate:** a direction was picked, or you said why none was needed; the system is written in one place; the states are listed; each choice traces to a reference or a principle.

## 5. Build: thin slices, riskiest first

- **Slice end to end, then widen.** One real slice with only the plumbing it needs, then the next, then a seam's second implementation, then polish. A working ugly slice beats a beautiful half.
- **Edit surgically.** Read before overwriting. If a script must rewrite a file, write to a temporary file and swap.
- **Commit as agreed in the grill** (recommend one per slice, saying what and why). If nothing was agreed, don't commit, and say so at handover. Without git, keep a copy before any risky rewrite.
- **Never commit secrets or personal data.** Ignore the runtime data folder first, and run `scripts/privacy-scan.sh` before every commit.
- **Narrate one line per slice,** and before anything risky. If something breaks, say so, fix it, and say how.

**Gate:** each slice works end to end on real input before the next one starts, or on a stand-in with the real check handed to the user.

## 6. Verify: prove it, don't assume it

Read `references/verify.md`.

- **Run the real thing and look at it,** with real input, at the sizes and conditions people will use. Look even when every test passes; tests and eyes catch different bugs.
- **Break it on purpose:** empty, huge, awkward, hostile, concurrent, interrupted.
- **Measure the budgets** and report the numbers.
- **Leave tests behind** for core logic and every bug fixed, and prove the situation each one covers really came up.
- **If you can't reach the real environment,** run the real code against a strict stand-in, and give the user a short list of what only they can check. "Can't sign in" is not "can't test".

**Gate:** every claim in the report was observed, not inferred. What you didn't check is named.

## 7. Ship: hand it over like it matters

Read `references/ship.md` before anything leaves the machine, and run the privacy scan. Shipping is whatever puts it in someone's hands: a release, a deploy, a page, a printed file, a finished object with instructions.

**Confirm before changing what a live audience sees,** and before anything you can't take back. Push, publish and send only what the user asked for.

**Gate:** the intended person could use it from what you handed over alone, and nothing private went with it.

## 8. Iterate: route again

Follow-ups are where quality slips, because the process gets dropped once something works. Take every new request through `references/iterate.md`; a small one takes a few lines. **A rejected result goes back to Frame, never straight to a rebuild:** guessing louder is how constraints get lost.

---

## How to talk to the user

- **Recommend, don't survey.** Offer options only when the choice is truly theirs; lead with your pick and why.
- **Plain language first,** then details; small builds get small messages.
- **Numbers over adjectives:** "about 16 seconds for 3 notes", not "fast".
- **Name the trade-offs** before they discover them. If they propose an approach, give its real cost and any better option; they choose.

## Definition of done

- [ ] The job, constraints and quality bars are met, or deferred with the user's agreement.
- [ ] Nothing speculative was added; every seam has its reason.
- [ ] Every state was tested with awkward input, and nothing jumps. Budgets were measured.
- [ ] Core logic and fixed bugs have tests.
- [ ] The privacy scan blocks nothing, and its REVIEW items were read.
- [ ] FORGE.md, if there is one, matches what was built, and `CLAUDE.md` points to it.
- [ ] The report says what was built, the biggest assumptions, what was verified and how, what wasn't, **what was skipped and why**, and what the user must do now.
