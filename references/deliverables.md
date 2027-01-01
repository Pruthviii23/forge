# Deliverables: what the phases mean for your kind of build

Read this opening and your own section, and skip the rest (`grep -n '^## '` lists them). If the build mixes kinds, read each one that applies and verify where they meet: a device and its app, a tool and its manual (every part, tool and size used in a step is on its list). Anything that runs unattended also reads Infrastructure.

## Five questions that work for anything

Use these when nothing below fits, or to check that a section covers your case:

1. **The real thing.** What will someone actually touch, and how will I observe it working?
2. **The interface.** Who or what touches it (a person, a program, a player, a reader, hands), and what states can it be in?
3. **The budgets.** Which numbers, if missed, make it a failure? What runs out first?
4. **The worst outcome.** What must never happen, and what stops it, even when my code is wrong?
5. **The handover.** What does the user need to receive, and what can't be undone once it's out?

## App or website with a UI (web, desktop, mobile, browser extension)

- **Real thing:** the running app in its real shell (browser, window, device or emulator), at the user's window size and one small size.
- **Interface:** screens and their states; `design.md`, scaled to the size. On phones, notifications and the lock screen are screens too: write their words, and keep private details off them.
- **Budgets:** load time, interaction latency, bundle or install size, idle CPU and memory, battery on mobile.
- **Break it:** offline, slow network, denied permissions, long strings, double clicks, back button, killed mid-write, an update over old data.
- **Hand over:** a URL or installer with a way back. **Phone stores have none:** release in stages, be ready to pause, and have the server refuse versions that are too old. Check store rules, review times and account requirements before grilling; they decide features (location, chat, payments, children), not just the date.

## CLI or script

- **Real thing:** the command run from a fresh shell on real files, including from another folder and in a pipe.
- **Interface:** names, flags, `--help`, exit codes, errors that say what to do next. Results go to stdout and messages to stderr; offer machine-readable output only if something will read it.
- **Budgets:** startup time, time and memory on the largest realistic input. Say whether caches were warm.
- **Break it:** spaces and unicode in paths, no input, huge input, no permission, Ctrl+C halfway, run twice.
- **Safety:** anything destructive previews by default, can be undone (move aside, don't delete), and never overwrites or leaves half-written files. Check that one item reached by two routes (overlapping folders, links) isn't counted twice, and check again right before acting.
- **Hand over:** one install line, one example that works when pasted.

## Library or SDK

- **Real thing:** the packed package, installed in an empty project and used as a stranger would, through every import style you support.
- **Interface:** names, types, errors, defaults. Write the five-line usage example before the code; if it reads badly, the design is wrong. Public surface is hard to take back, so keep it small, and start strict: loosening later breaks nobody.
- **Budgets:** number of exports and dependencies, bundled size, time on the largest realistic input.
- **Break it:** empty, single, duplicate, reversed, mixed and invalid input; the caller's data comes back unchanged.
- **Worst outcome:** a plausible wrong answer. Throw instead, and name the argument.
- **Hand over:** the packed file list checked, licence, changelog, supported versions, and a dry run of the publish. The user runs the real one.

## API or backend service

- **Real thing:** real requests against the running service, from a client that only knows the docs.
- **Settle first (hard to undo), where they apply:** what keeps customers' data apart even if a filter is forgotten; public ids that reveal nothing; money in whole minor units, totalled on the server; whether finished records can be edited or only corrected by a new one; a record of who did what; how a retried create avoids a duplicate.
- **Interface:** routes, payloads, errors, limits, versions. Write the example request and response before the code.
- **Budgets:** p95 latency, throughput, cost per request, recovery time.
- **Break it:** malformed input, wrong or missing auth, someone else's record id, retries and duplicates, timeouts in what it depends on, concurrent writes, killed mid-write; migrations on a copy of real data, then the previous release running on the migrated copy.
- **Safety:** authorise every request on the server, validate at the boundary, log without personal data.
- **Hand over:** a deploy with health check and logs, a changelog that names breaking changes, a tested way back, and who restores it when it breaks.

## Data pipeline or analysis

- **Profile it first,** before asking anything: rows per month, blanks, repeated ids, date formats, every status and currency.
- **Pin down the key word** ("growing", "best", "active") with the user: which measure, which period, against what. Compare like with like: same season, finished periods, one exchange rate, volume apart from price and refunds.
- **Say what luck alone could do.** Give a range; a difference inside it is "no clear change".
- **Real thing:** the full run on real data, plus a hand-checked sample traced from source to result.
- **Interface:** the output's schema, or the chart and the sentence people will repeat. State units, time zone, filters and row counts.
- **Budgets:** run time, cost, freshness, acceptable missing or rejected rows.
- **Break it:** duplicates, nulls, late or out-of-order data, a changed column, an empty day, a rerun (it should not double anything).
- **Worst outcome:** a wrong number that looks right. Count every row as used, merged or left out, and stop on a status, currency or name you haven't seen. Reconcile with an independent source; without one, recompute by a second route and ask the user to check one total.
- **Hand over:** the report as its reader will open it, how to rerun it, where each number comes from, known gaps.

## ML model, AI feature or agent

- **Start with** real examples and their right answers, split before you write a prompt or rule: some to work on, some sealed until the end. Score a dumb baseline (a rule, the majority class, one plain prompt). If it's good enough, ship that.
- **Real thing:** outputs on examples it hasn't seen, read by you, including the bad ones.
- **Interface:** what happens when it's unsure, wrong, slow or unavailable, and how a person corrects it.
- **Budgets:** quality on the sealed examples, with the costly mistake counted separately; latency; cost per call and per month. No failures in 100 tries can still hide a 3% failure rate.
- **Break it:** out-of-scope input, instructions hidden in any text it reads, empty or huge input, leakage between training and test data.
- **Safety:** it suggests until proven. Let it act alone on one kind of case at a time: record what it would have done, switch it on past an agreed error rate, and keep a cap, spot checks and an off switch. Prompt injection can't be filtered out reliably, so the model proposes and code picks the recipient, the records and the action. Ask whether the data may go to an outside provider.
- **Hand over:** the examples and scores with the feature, so the next change can be compared. If the examples hold personal data, keep them out of the repository and hand over the scores and a made-up sample.

## Game or interactive scene

- **Shape:** name the one verb, what makes it hard to master, and how a session starts, builds and ends.
- **Real thing:** playing the build you'll ship, or driving it in real time with real input events. A sped-up or frame-skipping run is an extra, not a substitute.
- **Interface:** what the player sees, hears and can do in each game state (free roam, dialogue, failure, pause), not loading and error screens.
- **Feel is checkable.** Response: something visible within a frame or two of each input. Motion: log the values behind it (acceleration, fall time, yaw rate, stopping distance); "feels off" is usually one value that's wildly wrong. Depth: script idle, mashing, careless and expert players against the real rules; skill must pay, and no single trick may win. Fun needs a person: say so, and hand over a two-minute play test.
- **Budgets:** frame time at the worst spot, draw calls, memory, load time.
- **Break it:** collide at top speed, do steps out of order, leave mid-dialogue, mash inputs, idle for ten minutes.
- **Art and assets:** a palette with a source, shading and line rules, and a look-dev page showing each asset alone (front, side, each pose). Build the "frame this one" camera helper first. Then check sizes and contact points by measurement; floating feet look fine in screenshots.
- **Hand over:** a build that starts in one step, with controls listed.

## 3D character or model

What it will be asked to do later decides how it's built now, so list that first: walk, fight, change clothes, show a face, carry things. Split it with `team.md`.

- **Settle before modelling, and freeze:** the engine and its naming for humanoid bones (matching it lets other people's animations play on yours), scale, which way it faces, rest pose, triangle budget. Check these in the engine's own docs.
- **Skeleton first.** A root bone on the ground, then hips, spine and limbs; mirrored names for left and right; twist bones where wrists and thighs turn. Note which way each joint turns and how far. Bones that deform the body stay apart from the controls that move them.
- **Body next.** Edge loops around every joint that bends, more where it bends further. Few bones per vertex; many engines read four.
- **Clothes as separate pieces,** never painted on. Tight ones follow the body's weights, with the skin beneath hidden. Loose ones (skirt, cape, hair) get cloth or spring bones, with simple shapes on the body to collide with.
- **Code drives named joints,** each with its limits in one table, so a new move never touches the mesh.
- **Real thing:** the exported file in the game engine, not the Blender viewport.
- **Break it:** deep squat, high kick, arms overhead, full wrist twist, a sudden stop at a run. Look from front, side and back. Measure lost volume at the joints, cloth passing through skin, and feet sliding or floating.
- **Done when** a walk and a punch it wasn't built for both play cleanly on it.

## Infrastructure, automation or CI

- **Real thing:** the plan or diff first, then a run in a throwaway environment, then the real one with the user's go-ahead. For a safety net (backup, failover, alert), the real thing is the rescue: run it using only what would be left.
- **Interface:** the config people edit, the alerts they get, the runbook at 3 a.m.
- **Budgets:** monthly cost, run time, recovery time.
- **Break it:** run it twice, kill it halfway, expire a credential, remove a dependency, restore from the backup.
- **Safety:** least privilege, secrets in a store, protection on anything holding data, limits so a loop can't run up a bill or spam people. A dead job is quiet too, so something else must notice when it stops running. If they're exposed today, give them the quickest stopgap before you build.
- **Hand over:** a runbook for someone alone with it: is it healthy, what to do when the alarm fires, pause, undo, recover from nothing. List what they must keep somewhere else (keys, passphrases), and have them practise the recovery once.

## Firmware or electronics

- **Real thing:** the code on the actual board with real sensors; a simulator is a stand-in, so say so. Without the board, the user is your test rig: give bench steps one part at a time, with a measured value to send back for each assumed one. If it will run unattended, it first runs for several days with someone there.
- **Interface:** buttons, lights, sounds, serial output, state readable at a glance, no test mode that can be left on, and what it does when it's confused.
- **Worst outcome:** often two that pull opposite ways (flooded or dried out), so "off" isn't always safe. Decide what each failure falls back to, and add one limit that doesn't depend on your code: a timer, a fuse, a tank that only holds so much.
- **Budgets:** first, whatever runs out over the whole time it must work (water, battery, storage). Then current draw, heat, timing, cost of parts; flash and RAM if tight.
- **Break it:** power loss mid-write, noisy, stuck or unplugged sensors, clock rollover, low battery, days of uptime.
- **Safety:** check voltage, current and polarity from the datasheet before power goes on; anything on mains, lithium cells or moving machinery gets a warning and a competent person's check.
- **Hand over:** wiring diagram, pin table, parts list, flashing steps, a way to recover a bricked board, a note for whoever minds it.

## Physical build (furniture, props, prints, models, repairs)

- **Real thing:** you usually can't touch it, so the user is your test rig. Say so early.
- **Test piece first:** one joint, print or mock-up at true size, before the full build. If the user builds alone from your instructions, make it a stop point, placed before the buying or cutting it could waste: what to do, the number that passes, what to do if it fails, and a blank for the measured value beside the assumed one.
- **Interface:** how it's held, assembled, repaired, stored. Drawings with dimensions, tolerances and the order of steps.
- **Budgets:** the worst real load and where it acts (a lean on the front edge, not just the weight on top), with a safety factor; what it's fixed to and what that can hold; weight, cost, tools owned, hours.
- **Check:** units, clearances, material compatibility (some glues dissolve foam), grain and print direction, mirrored or upside-down parts.
- **Safety:** two worst outcomes, failing in use and hurting the builder (hidden cables, old coatings, blades, heat, fumes). Name each at its step. Structure, gas, mains or weight above people needs a qualified person; otherwise, a load test with nobody underneath.
- **Hand over:** cut list, parts list with alternatives, steps starting with the test piece, and which numbers are measured and which are assumed.

## Document, deck or print

- **Real thing:** the exported file with every page looked at, or the text at the width it will be read (375 px for a phone), and a test print if it will be printed.
- **Interface:** the reader. What will they decide or do, and can they get there from the first page and the headings alone?
- **Structure before prose:** agree the outline and the one-sentence message first; that's part of the Shape gate.
- **Prose:** ask for something the user wrote and match it. Then read the draft cold, as its reader: cut a third, cut any sentence that would fit someone else's document, and rewrite what sounds machine-made (neat contrasts, threes, punchy fragments, a summing-up last line).
- **Budgets:** length, reading time, page count, file size.
- **Break it:** text cut off at the page edge (measure it), page breaks through tables, fonts missing on another machine, greyscale, long names, broken links. For print: the user's paper size, margins, bleed, and a ruler mark if anything is traced.
- **Worst outcome:** a wrong fact, or a promise they didn't make, under the user's name. Trace every figure and quote, and sound no surer than the source. If a fact or example is missing, ask once, then write around it; never supply a plausible one. List what the text says the user did, heard or will do, for them to confirm.
- **Hand over:** the file in the format they'll send, plus an editable source.

## Hosted page or artifact (no repository)

- **Real thing:** the published page, opened as the intended viewer and not only as its owner.
- **The host's rules win over forge's** on design, storage and publishing. Learn what the host can do before asking the user anything; its limits decide the architecture.
- **Interface:** every state per role: first visitor, returning, signed out, not allowed, organiser.
- **Break it:** many people at once, HTML in user text, one role trying to read another's data. If you can't sign in as each role, use a strict stand-in (`verify.md`).
- **Hand over:** the link, who can see and edit it, what's stored and how to reset it, and a two-minute test for the user to run with a second person. Commits, tags and setup scripts don't apply; say so in one line.
