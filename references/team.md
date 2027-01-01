# Team: splitting a build among agents

Split for attention: each part gets someone who thinks about nothing else, and you keep the whole in view. It isn't free, so split only where it changes the result.

## When to split

Split when at least one is true:
- the parts need different skills (rigging and cloth; payments and story)
- later work has to move, swap, animate or test a part on its own
- it's more than one conversation can hold with care

Don't split a fix, a task, or anything where the parts can't be described without each other. Two agents in the same file is one job. No agent tool? Use the same split and do the parts one at a time yourself.

## Cut at the joints

1. **Look past this build.** List what will be asked of it next ("she walks, fights, changes clothes"). You won't build those now, but they decide where the cuts go.
2. **Cut where those jobs need to take hold:** wherever the finished thing must bend, change or be replaced separately. Never into equal shares, and never by file type.
3. **Test each cut.** Can the part be checked alone, and replaced without touching its neighbours? If changing one always changes the other, they're one part.
4. **Find the part everything hangs on** (the skeleton, the data model, the rules of the game). Build it first, prove it, freeze it. The rest can then go side by side, about three at once.

A game character, for example:

| Part | Hangs on | Gives the others | Proven alone by |
| --- | --- | --- | --- |
| Skeleton and joints | nothing | bone names, rest pose, scale, which way each joint turns | every joint bends the right way and stops where a real one does |
| Body | skeleton | mesh with edge loops at the joints, skin weights | a pose sheet (squat, high kick, arms overhead) with no collapsing |
| Clothes | body, skeleton | separate pieces that can be swapped | the same poses with no skin poking through; loose cloth swings and settles |
| Motion | skeleton | one named control per joint, for code to drive | a walk and a punch play on it |

Then all of it together, in the real game engine. The same thinking for an app that syncs with GitHub: the repository work (push, pull, merge), the report on what changed, and the screens, meeting at one agreed shape for "a change" and "a clash".

## The contract

Before anyone starts, write `team/contract.md`, a page at most: the job in two lines, the feel in three, who owns which folder, the lines that must stay true, and **what passes between parts: exact names, units and formats, with one real example.** Only the lead edits it. When it changes, rewrite the line and tell everyone it touches.

## Two kinds of agent

| | Maker: carries out | Specialist: decides |
| --- | --- | --- |
| Use for | most parts | the one or two parts that decide whether the result is good: the look, the feel, the rig, the cloth |
| You give | every decision: files, names, values, words, and the check that proves it | the goal, the contract, and the question you most want answered. No instructions |
| They do | exactly that, and report gaps instead of filling them | research at the source, try, decide with a reason, tune |
| Model | Sonnet, medium effort | Sonnet, high effort |

The lead is this conversation, on the strongest model you have. Use a general-purpose agent and set its model. Every brief has the same bones:

> You own <part>, in <folder>. Read `team/contract.md`, and `team/<part>.md` if it exists. <The order, or the goal and the question.> Done when <check> passes. Stay in your folder; if something outside it is wrong, report it. Send long output to a file and print the last lines. Finish by rewriting `team/<part>.md`, then answer in 8 lines (specialist: 20): done or not, what you decided and why, numbers, what's still weak.

## Handover files

`team/<part>.md`: one per part, written by whoever worked on it last, for whoever is next.

- **At most 15 lines:** what exists and works, the one command that checks it, traps, what's open.
- **Rewritten whole every time, never added to.** What's no longer true or needed disappears. The hundredth version is as short as the first.
- **No logs, reviews or reports in files.** Reports go in the answer, reasons go in FORGE.md as one line, and history belongs to git.
- **When the build is finished,** move what the next person needs into FORGE.md or the code's own notes, and delete `team/`.

`scripts/notes-check.sh` measures all of this. Run it after every round.

## The lead's job

- **Keep** the grill, the split, the contract, the joining and every word to the user. Don't build what you handed out.
- **Look early.** Ask for a rough first result; a wrong direction is cheap to change then.
- **Never accept a part on its report.** Run its check, use the real thing, look at it. Expect to send most parts back once.
- **Send back what you saw,** not a guess at the fix, to a specialist; the exact correction to a maker.
- **Sent back twice for the same thing?** The split or the order is wrong. Recut it, or do it yourself.
- **Join one part at a time and run the whole after each.** Things break at the joints: names, units, two parts saying the same thing differently.
- **Judge the whole as its user would:** does it feel like one thing, made by one hand?

## What it costs

Every agent re-reads its own conversation at every step, so long conversations are the bill. In trials on one website, makers with exact orders carried about a quarter of the context that deciding specialists did, and the build with five specialists used about three times as much as the one with makers.

- **Makers by default, at most two specialists.**
- **One job per agent.** For a new round, start a fresh agent from the handover file instead of waking one with a long conversation, unless it's a quick correction.
- **Say it before you start:** how many agents, and that it will be heavy. If usage is tight, run them one at a time, or use none.
- **Cut off by a limit?** Files are as the agents left them. Look at the state first, then carry on from the handover files.
