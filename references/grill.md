# Grill: interview until the plan is resolved

The goal is a shared understanding of the plan, reached by walking the design tree branch by branch and resolving dependencies between decisions in order. Grilling is not a questionnaire: every question exists because its answer changes what gets built.

## Protocol

1. **Explore before asking.** If the codebase, the machine, the docs or a quick search can answer it, find out yourself. Check installed tools, existing files, hardware and accounts. Ask only about intent, taste, priorities and trade-offs.
2. **One question per turn.** Never a wall of questions. Each question carries:
   - why it matters (what changes depending on the answer)
   - your recommended answer, with the reason
   - the main alternative, in a phrase
3. **Dependency order.** Ask the root decisions first; a branch's questions wait until its parent is settled. Typical roots: platform, where data comes from, who uses it, privacy model, budget.
4. **Restate after each answer** in one line, as a decision, so misunderstandings surface immediately.
5. **Stop when** no remaining question would change the architecture or the user-visible behaviour. Everything else becomes a written assumption.
6. **Close with a decision list:** decision, answer, reason, and open assumptions.

## Calibrating depth

| Signal from the user | Depth |
| --- | --- |
| "grill me", "poke holes", "challenge this" | Deep: every branch, including edge cases and failure modes, until resolved |
| An idea phrased as a question ("is this possible?") | Medium: feasibility first, then the 3 to 6 root decisions |
| A detailed request with clear quality bars | Light: state your assumptions in a short list, ask only what's truly ambiguous, then proceed |
| "Just build it", "go ahead" | Minimal: assumptions list only; ask nothing unless something is blocking |

When the user has already answered something, even in passing, don't ask it again. Re-read their message for buried requirements first.

## Question bank

Pick the questions whose answers would change the build. Skip the rest.

**The job**
- What does a good day with this look like? What do you do first when it opens?
- Who else uses it, if anyone? Does it ever leave your machine?
- What would make you stop using it after a week?

**Scope and YAGNI**
- What's the smallest version you'd actually use daily?
- Which of these features could wait for version two?
- You said "easy to expand": expand in which direction? (more data sources, more screens, more rules, more users?) Each answer is one seam; anything not named isn't one.

**Data**
- Where does each piece of data come from? Is it already on the machine?
- What must be stored, for how long, and what must never be stored?
- What happens to the data when the app is closed, uninstalled or moved?

**Constraints and budgets**
- What's the performance budget (CPU, memory, battery, latency)? What would count as "it slows me down"?
- Offline? Local only? Which platforms?
- Any cost limit: API spend, hosting, hardware such as GPU memory?

**Design and feel**
- Show me two or three things you think look great, and one that you hate. What specifically?
- Dense and technical, or calm and spacious? Dark, light, or both?
- Desktop app, web page, CLI, or something else? Does it start with the system?

**AI and automation (when a model is involved)**
- What should the model decide, and what must stay with you?
- When it's unsure, what should happen: ask, stay neutral, or skip?
- How fresh do its outputs need to be, and what's an acceptable cost per refresh?

**Failure and trust**
- What's the worst thing this could do by mistake? (delete, send, leak, mislabel)
- Should it ever act on its own, or only suggest?
- How will you know it's working, or that it's wrong?

**Shipping**
- Where does it live (a repo, a release, just this folder)? Public or private?
- How often do you want commits and releases?
- Who installs it, and how technical are they?

## Anti-patterns

- Asking what you could have found by looking.
- Asking several questions at once, or questions without a recommendation.
- Grilling past the point where answers change the build.
- Treating the user's casual phrasing as optional ("not fugly" is a requirement).
- Forgetting an answer and asking again later.
