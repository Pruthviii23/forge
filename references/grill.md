# Grill: interview until the plan is resolved

The goal is a shared understanding of the plan, reached by walking the design tree branch by branch and resolving dependencies between decisions in order. Grilling is not a questionnaire: every question exists because its answer changes what gets built.

## First, map the whole job

People name the step they can picture. "Let me push my changes to GitHub from the app" names one button, but the job is keeping the app and GitHub in step. Build only the button and they're back for pull tomorrow and for clashes next week. Finding the rest is your work, not theirs.

For every action in the request, now or in a later follow-up, write down what the person lives through from the moment before it to a month of using it. Six questions find what's missing:

1. **Its other half?** Push and pull, add and remove, connect and disconnect, send and receive, import and export.
2. **Before:** what should be checked or shown before it happens?
3. **When reality disagrees:** someone else changed it too, half of it failed, access ran out, there's nothing to do, it's offline.
4. **After:** how do they see what happened at a glance, and can they take it back?
5. **The fiftieth time:** what gets tedious, piles up, needs sorting, or should happen by itself?
6. **What comes next?** What they'll want to do with the result, which this must not block.

Read the official docs of whatever the job touches (GitHub's, Blender's, the bank's). Their states and errors are the steps you'd otherwise miss.

Then sort what you found:
- **Needed:** the job breaks or misleads without it. Build it, and say so.
- **Choice:** sensible people would differ. Ask, with your recommendation.
- **Later:** useful, but the job works without it. One line on the list.

For that push button:

| | |
| --- | --- |
| Needed | Push, after showing what will go up and checking it for secrets. Pull, after a background scan: what changed, what's safe, what needs a look, what clashes, whether it still runs, in a report of a few lines. A way through a clash. Clear words when access ran out or there's nothing to do. Undo for a pull |
| Ask | "When both sides changed the same lines, show both and let you pick (my pick), or always keep yours?" "Should it pull by itself, or tell you something's new and wait (my pick)?" |
| Later | Several branches, pull requests, issues |

Show them this map in a few lines, together with your questions: "This is the whole job as I see it. Strike what you don't want." No other message saves as many rounds.

**If they come back for a missing piece, map the job again before adding it.** One miss means there are more.

## Protocol

1. **Explore before asking.** If the codebase, the machine, the platform's docs or a quick search can answer it, find out yourself. If only the user can reach it, give them one read-only command to paste back. Looking first often reveals the real root question, which is rarely the obvious one. For tool size and up, also look for what already does the job, and open with it: "X does this. Have you tried it, and what went wrong?"
2. **Each choice you ask about carries** why it matters (what changes depending on the answer), your recommended answer with the reason, and the main alternative in a phrase. A fact only the user knows ("how long does it take today?") carries no guess: a recommended answer there is an invented fact waiting for a yes.
3. **Dependent questions go one at a time.** Ask the root decisions first; a branch waits until its parent is settled. Typical roots: who uses it, where it runs or lives, where the data or material comes from, what must stay private or safe, budget, and when it's needed by. Among roots, start with the hardest to undo.
4. **Independent questions can go together,** up to about four, when no answer would change another question. Use the question tool if there is one, so each takes a click.
5. **Restate each answer** in one line, as a decision, so misunderstandings surface immediately.
6. **Stop when** no remaining question would change the architecture or what the user sees. Everything else becomes a written assumption.
7. **Write results down as they're settled,** one line each, in FORGE.md: the decision and why, or the step of the job it adds. Results only, never the discussion. A changed answer replaces its line.
8. **Check each answer against what's written:** the code, the docs, earlier decisions. If they disagree, say so at once: "FORGE.md says nothing leaves this machine, and this sends data out. Which holds?" If a word could mean two things ("sync", "account", "level"), agree on one and note it under Words.
9. **For a big build, close with what it will take** (parts, agents, research, paid services), so the user can choose a smaller size now.

## Calibrating depth

Size sets how much must be settled. The user's signal sets how much of it you ask, and how much you assume.

| Signal from the user | Depth |
| --- | --- |
| "grill me", "poke holes", "challenge this" | Deep: every branch, including edge cases and failure modes, until resolved. Every few turns, say roughly how many questions are left and offer to decide the rest |
| "Think like a product manager", "a complete product" | Full map of every action, with the missing steps found by you. Ask only the real choices |
| An idea phrased as a question ("is this possible?") | Assumptions only until feasibility is answered; the root decisions if they go ahead |
| A detailed request with clear quality bars | Light: state your assumptions in a short list, ask only what's truly ambiguous, then proceed |
| "Just build it", "you decide", "go ahead" | Minimal: post the 3 to 5 assumptions with the biggest consequences, then keep building without waiting. Ask only if something is blocking or can't be undone |
| A follow-up on something already built | The map of the new action, and only what's new; see `iterate.md` |

"You decide" hands you the choices, not the right to hide them. Ten decisions the user first sees in the final report are ten chances to have built the wrong thing.

When the user has already answered something, even in passing, don't ask it again. Re-read their message for buried requirements first.

## Question bank

Pick the questions whose answers would change the build. Skip the rest.

**The job**
- What does a good day with this look like? What do you do first with it?
- Who else uses it, if anyone? Does it ever leave your machine, desk or team?
- What would make you stop using it after a week?

**Scope and YAGNI**
- What's the smallest version you'd actually use?
- Which of these could wait for version two?
- You said "easy to expand": expand in which direction? (more data sources, screens, rules, users, levels, sizes?) Each answer is one seam; anything not named isn't one.

**Data and materials**
- Where does each input come from? Do you already have it?
- What must be stored, for how long, and what must never be stored?
- What happens to it when this is closed, uninstalled or moved?

**Constraints and budgets**
- What would count as "too slow", "too heavy" or "too expensive"?
- Where must it work: desktop app, web page, CLI or something else; which platforms; offline; which room, which weather?
- For something physical: what will it be fixed to, and do you own or rent?
- What do you already own that it should use: accounts, hardware, tools, parts?

**Design and feel**
- Show me two or three things you think are great, and one you hate. What specifically?
- Who should love this, and what would embarrass them?
- Dense or spacious? Dark, light, or both?
- What must it never be mistaken for?

**AI and automation (when a model or a schedule acts)**
- What should it decide, and what must stay with you?
- When it's unsure, what should happen: ask, stay neutral, or skip?
- How fresh do its outputs need to be, and what's an acceptable cost?
- Do you have past examples with the right answer, and may this data go to an outside provider?

**Failure and trust**
- What's the worst thing this could do by mistake? (delete, send, leak, mislabel, break, hurt)
- Who must *not* be able to see or do something?
- Should it ever act on its own, or only suggest?
- How will you know it's working, or that it's wrong?

**Shipping**
- Where does it live, and who can see it?
- How do you want commits handled: at each stable stage, only at the end, or only when you ask? Same for pushing and releases.
- Who sets it up, and how technical are they?
- If you'll sell it: who runs it, who restores it when it breaks, and what do the law and your contracts require?

## Anti-patterns

- Grilling past the point where answers change the build.
- Building the one step they named and waiting to be told the rest.
- Treating casual phrasing as optional ("not fugly" is a requirement).
