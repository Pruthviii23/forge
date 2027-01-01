# forge

A Claude Code skill for taking a build of any kind from a rough thought to a researched, well-designed, verified and shipped result: made with intent, not slop.

```
Route -> 0 Frame -> 1 Grill -> 2 Research -> 3 Shape -> 4 Design -> 5 Build -> 6 Verify -> 7 Ship -> 8 Iterate
```

It works for apps, websites, CLIs, libraries, APIs, data and ML work, games, infrastructure, firmware, documents, hosted pages and physical builds. The phases stay the same; what counts as "the interface", "the real thing" and "shipping" changes with what you're making.

- **It scales.** Every job is routed first: what kind of request, what size (from a spike or a single task in an existing project up to a large build with many parts), what deliverable. You're told what's being skipped and why.
- **Each phase ends at a gate** that must hold before the next one starts.
- **It sees the whole job.** Ask for a push button and it also works out pull, clashes and what-changed reports, builds what the job can't work without, and asks about the real choices.
- **It asks well.** Every question comes with a recommendation, and nothing is asked that could be looked up.
- **It splits big builds among agents,** cut where the finished thing needs to move or change, with one conversation leading and checking every part. This uses more of your limit; say "no agents" to turn it off.
- **It builds only what's needed** (YAGNI), with room to extend only where you said it should grow.
- **It remembers, briefly.** Decisions and a one-paragraph handover live in a `FORGE.md` in your project. It's rewritten each time, never added to, and a script checks that it stays short.
- **It proves things.** Real runs, awkward data, before and after numbers, and a plain list of what wasn't checked.

## Install

Clone it into your global skills folder:

```bash
# macOS / Linux
git clone https://github.com/Pruthviii23/forge.git ~/.claude/skills/forge

# Windows (PowerShell)
git clone https://github.com/Pruthviii23/forge.git "$env:USERPROFILE\.claude\skills\forge"
```

Then type `/forge` in Claude Code, or describe something you want to make and it triggers on its own. To update a clone, run `git pull` in that folder. If you copied the folder instead, replace it with a fresh copy.

## Layout

| File | What it covers |
| --- | --- |
| `SKILL.md` | Routing, the phases and their gates, how to talk to the user, definition of done |
| `references/deliverables.md` | What the phases mean for each kind of build, and five questions for anything not listed |
| `references/grill.md` | Mapping the whole job, questioning protocol, depth calibration, question bank |
| `references/research.md` | The question list, six research threads, a wide pass and a deep one, turning findings into decisions |
| `references/architecture.md` | YAGNI in practice, extension seams, patterns, existing codebases, safety |
| `references/team.md` | When and how to split a build among agents, the contract, handover files, what it costs |
| `references/design.md` | Directions, tokens, anti-slop rules, states, access, interfaces that aren't screens |
| `references/verify.md` | Proving it works, tests, budgets, what to do when you can't run it |
| `references/ship.md` | Privacy scan, releases, live audiences, setup and README |
| `references/iterate.md` | Extending, fixing bugs, and recovering from a rejected result |
| `references/case-studies.md` | Four worked examples, to calibrate depth |
| `assets/FORGE.md` | Template for the project's decision file |
| `scripts/notes-check.sh` | Says when `FORGE.md` or a handover file has grown too long |
| `scripts/privacy-scan.sh` | Finds keys, credentials and personal details before you share a repository |

`SKILL.md` stays short and loads the other files only when a phase needs them.
