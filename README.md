# forge

A Claude Code skill for taking an idea from a rough thought to a researched, well-designed, verified and shipped build: made with intent, not slop.

```
0 Frame -> 1 Grill -> 2 Research -> 3 Shape -> 4 Design -> 5 Build -> 6 Verify -> 7 Ship -> 8 Iterate
```

Each phase ends at a gate that must pass before the next. Grilling the plan (one question at a time, each with a recommendation) and YAGNI (build only what's needed, with extension seams only where change is actually named) are built in.

## Install

Clone it into your global skills folder:

```bash
# macOS / Linux
git clone https://github.com/Pruthviii23/forge.git ~/.claude/skills/forge

# Windows (PowerShell)
git clone https://github.com/Pruthviii23/forge.git "$env:USERPROFILE\.claude\skills\forge"
```

Then type `/forge` in Claude Code, or describe a new idea and it triggers on its own. To update, `git pull` in that folder.

## Layout

| File | What it covers |
| --- | --- |
| `SKILL.md` | The workflow, the gates, how to talk to the user, definition of done |
| `references/grill.md` | Questioning protocol, depth calibration, question bank |
| `references/research.md` | Five research threads and how to turn findings into decisions |
| `references/architecture.md` | YAGNI in practice, extension seams, patterns, up-front decisions |
| `references/design.md` | Tokens, anti-slop rules, showing data, layout stability, every state |
| `references/verify-ship.md` | Verification, privacy scan, release ritual, setup a stranger can follow |
| `references/case-study.md` | A worked example of the whole loop, to calibrate depth |

`SKILL.md` stays short and loads the reference files only when a phase needs them.
