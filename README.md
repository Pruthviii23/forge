# forge

A Claude Code skill for taking a build of any kind from a rough thought to a researched, well-designed, verified and shipped result: made with intent, not slop.

```
Route -> 0 Frame -> 1 Grill -> 2 Research -> 3 Shape -> 4 Design -> 5 Build -> 6 Verify -> 7 Ship -> 8 Iterate
```

It works for apps, websites, CLIs, libraries, APIs, data and ML work, games, infrastructure, firmware, documents, hosted pages and physical builds. The phases stay the same; what counts as "the interface", "the real thing" and "shipping" changes with what you're making.

- **It scales.** Every job is routed first: what kind of request, what size (spike, tool or product), what deliverable. You're told what's being skipped and why.
- **Each phase ends at a gate** that must hold before the next one starts.
- **It asks well.** Every question comes with a recommendation, and nothing is asked that could be looked up.
- **It builds only what's needed** (YAGNI), with room to extend only where you said it should grow.
- **It remembers.** Decisions and constraints live in a `FORGE.md` in your project, so they survive long builds and new sessions.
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
| `references/grill.md` | Questioning protocol, depth calibration, question bank |
| `references/research.md` | Five research threads, how much is enough, turning findings into decisions |
| `references/architecture.md` | YAGNI in practice, extension seams, patterns, existing codebases, safety |
| `references/design.md` | Directions, tokens, anti-slop rules, states, access, interfaces that aren't screens |
| `references/verify.md` | Proving it works, tests, budgets, what to do when you can't run it |
| `references/ship.md` | Privacy scan, releases, live audiences, setup and README |
| `references/iterate.md` | Extending, fixing bugs, and recovering from a rejected result |
| `references/case-studies.md` | Four worked examples, to calibrate depth |
| `assets/FORGE.md` | Template for the project's decision file |
| `scripts/privacy-scan.sh` | Finds keys, credentials and personal details before you share a repository |

`SKILL.md` stays short and loads the other files only when a phase needs them.
