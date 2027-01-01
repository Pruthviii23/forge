# Iterate: everything after the first version

Read the Handover and "Must stay true" in FORGE.md first, and the rest when a step needs it. If there isn't one, rebuild the "must stay true" list from the conversation, the code and the README before touching anything. (An ordinary fix doesn't need a new FORGE.md; keep the list in the conversation.) Then pick a path.

| They say | Path |
| --- | --- |
| "Add...", "can it also...", "support..." | Extend |
| "It's broken", "it jumps", "it feels wrong", "it's too slow" | Fix |
| "Better, but...", "a bit much", "not quite enough" | Tune |
| "Too generic", "not what I meant", "make it more fun", "redesign it" | Reset |
| "Clean this up", "upgrade it", "move us to...", "make this fit for the team" | Rework |

**One task in a project forge didn't build** takes the same paths. Spend the first minutes on how the project does things: its instructions file, its tests and how they're run, and the last change most like yours. Then touch as little as the job needs.

Your steps here replace the numbered phases and their gate lines. Say the route in a line, open another reference only when a step calls for it, and match the ceremony to the size of the change and the rigour to the project's stakes.

One message can hold several. Answer every part in your first reply, even parts you'll do later. A serious live bug goes first; then the look, if it's being changed; then the bugs that survive that; then additions.

At the end of each, rewrite the Handover and any line that's no longer true; don't add a record of what you did. If `scripts/notes-check.sh` says the file is too long, shorten it. The first time you cut down a file that isn't in git, save the old one as `FORGE-archive.md`, and don't read it unless asked.

## Extend: a small loop inside the existing shape

1. **Frame in a line:** what's added, and what must not change.
2. **Learn the house style.** In a codebase you didn't write, read how it names, tests, structures and styles things, and do the same. Reuse its components and tokens. Don't bring a new framework, seam or pattern into someone else's architecture without asking.
3. **Map the whole job of the new action** (`grill.md`, first section). "Add a push button" is rarely only a button. Build what it can't work without, ask about the real choices, and skip what's already settled. If they're asking for a piece you missed last time, map the job again: there will be more.
4. **Research and design take one line each,** unless the request enters a new domain: a new look, tone, audience or platform, or outside rules such as tax, law or safety. (A dark theme from existing tokens isn't new.)
5. **Shape within the existing seams.** If it doesn't fit one, say so before bending it. "Probably later" isn't a request to build: choose a data shape that won't block it (a list of payments, not one gift-card field), prove that with a stand-in in a test, and put the rest on the "later" list.
6. **Build, verify and ship it.** If you touched shared code, compare the key numbers of everything else that uses it (`verify.md`).

**Bugs you notice on the way:** don't fix them silently. If one makes the new part wrong, ask before going on. Otherwise finish, then report each with an input, what happens, and what should. Fix them separately, if the user says yes.

An addition as big as a product of its own runs the full phases, inside these conventions.

## Fix: turn the complaint into a number

**If it's live and doing harm** (data loss, money, a leak, an outage), stop the damage first: roll back, switch it off or restrict access, with the user's go-ahead.

1. **Reproduce it under the user's conditions** before reading for causes. If it looks fine to you, find what differs (size, data volume, version, cache, hardware, timing) and push on that until it breaks. If you can't reproduce it, say so and ask for the one detail that would help most. Never declare an unseen bug fixed.
2. **Log everything relevant at once,** step by step, until the cause is a value you can point to. One bug often has several causes; logging one theory at a time finds them one round trip at a time.
3. **Hold your first theory loosely.** State what you'd expect to see if it were true, then check.
4. **Know what right is.** When two results disagree, or the answer is a business or legal rule, find out which is correct (tests, docs, a source) before changing either. If it's the user's call, ask, with your recommendation.
5. **Fix the cause** with the smallest change. If you're patching a symptom on purpose, say so.
6. **Prove it** with before and after numbers from the same conditions, then across varied input. If any difference is left, there's another cause: go back to 2.
7. **Add a test that fails without the fix.** Check that it does.
8. **Look for siblings:** fix the same mistake elsewhere and report different ones. Compare the key numbers of everything that uses the code you changed, before and after (`verify.md`). If the bug wrote bad data, that needs repairing too.

"Too slow" is a bug: profile before changing anything, and change what the profile says.

Report: what was wrong, why, what changed, the numbers, who or what it already affected, and what the user must do, including getting the fix live.

## Tune: right direction, wrong strength

Keep the direction and its signature moves. Name the few things causing the complaint, say what changes and what stays, and do it without asking. If everything shouts, pick the one thing that should. Check it against "must stay true", look at it, and record what was too much or too little under Rejected.

## Reset: a rejected result goes back to Frame

A rejection means the direction was wrong, not the volume. Reacting straight to the words ("too generic", so louder; "too safe", so louder still) burns a full build each time and drops things nobody asked you to drop.

1. **Open the current version and use it.** A complaint about looks can hide something broken.
2. **Restate, in two lines, what they rejected and what must stay.** Rejecting the style is not rejecting the theme, the audience or the constraints.
3. **Find the reason under the word.** "Generic" could mean the layout, the copy, the idea or the lack of a point of view. If one question would settle it, ask it with your best guess.
4. **Research before drawing.** Taste is a domain. Look at real references for the feeling they named, and end with "so we will...".
5. **Offer two or three distinct directions** (`design.md`, section 1), each a line or a quick sketch, with a recommendation. They'll often pick a different one, which is why you ask. Put the restatement, any question and the directions in one short message, so they wait once.
6. **Build the chosen one as new work.** Shape any new data and access rules first, list the states, then verify and ship as for a new build. Keep whatever still works: data, logic, access rules, tests. Before showing it, check it against every "must stay true" line.
7. **Record the rejection and its reason** in FORGE.md.

Being pushed ("why are you playing safe?") is a request for a bolder direction, not for less process. Bold comes from research and commitment to one idea.

If a second direction is rejected, stop building. Ask for something they love and something they hate, and work from those.

## Rework: same behaviour, new insides

For refactors, migrations, upgrades, and scripts made fit for other people.

1. **Write down what must not change** (outputs, data, interfaces, speed) and capture it first: passing tests, or saved real outputs to compare with.
2. **Name what gets better** and how you'll know. If it's only "a mess", ask what hurts.
3. **Small steps, each working and undoable.** No features mixed in. Report bugs you find; don't fix them silently, because someone may rely on them.
4. **If data moves:** rehearse on a copy, compare counts and totals and a hand-checked sample, test the way back, and get a yes before the real run. Keep the old store until the new one is proven.
5. **Compare with step 1** and report every difference, including the ones you intended.
