# Verify: observe, don't assume

What counts as "the real thing" depends on the build; see your section of `deliverables.md`.

## Run the real thing and look at it

- Start it as the user would (the installed app, the published page, the exported file, the board), not only through a dev server or a unit test.
- Use real input where possible; seed realistic, awkward input where not.
- **If it can be seen, finish by looking at it, at two sizes or conditions** (the usual one and the tightest one), even when every test passes. Tests catch what you thought of. Eyes catch the stretched form, the button covering text and the logo that's upside down. Measurement catches what looks fine and isn't.
- **Test the thing you ship, not a lookalike.** If a test page is needed, generate it from the real one with the smallest possible change.
- Read the logs after each run for errors and warnings.

## Break it on purpose

- **Empty:** first run, no data, a dependency missing.
- **Huge:** long strings, many items, long ranges, the widest value that can appear.
- **Awkward:** apostrophes, accents, emoji, right-to-left text, HTML in a text field, two things with the same name.
- **Small:** the minimum window, page, screen or memory.
- **Concurrent:** a second instance, two requests at once, double clicks.
- **Interrupted:** closed, unplugged or cancelled halfway, then started again.
- **Stale:** an update over old data or cached assets, a day rolling over.
- **Hostile:** invalid input to every boundary, one user asking for another's data, a cross-origin request to a local server.

Test the worst outcome named in Shape first, and show that what prevents it works.

**Measure layout, don't eyeball it.** For "does it jump" or "does it overlap", use a script: element heights across all values, elements crossing the scrollbar lane, `scrollWidth > clientWidth`.

## Tests worth leaving behind

Follow the project's test setup if it has one. Otherwise use the lightest thing that runs with one command.

- Cover the core logic, the worst outcome, and every bug you fix. Skip tests that only restate the code.
- **Prove the rule fired.** A new test that passes first time may be testing nothing. For each rule it says holds, check that the situation came up (cars really stopped at red lights, not just "no car ran one"), or break the code and watch the test fail.
- **Don't fit thresholds to results.** If you change one, say which real-world figure the new one comes from, or that it's empirical.
- **Changed shared code? Compare the key numbers of everything that uses it,** before and after. Pass or fail hides drift: a stopping distance can go from 36 m to 40 m and still pass.
- If the project has CI, the tests run there. For a product without it, offer to add it.

## Budgets

- Measure at idle and at the worst realistic load. Also measure growth: disk per day, cost per month, memory over an hour.
- For "faster" or "smaller" claims, measure the previous version under the same conditions. A temporary `git worktree` of the last release gives you one without disturbing your work.
- Take the numbers in the report from the exact command the reader will run, and say whether caches were warm.
- If a budget has to move, `architecture.md` says who decides.

## When you can't run it

You may lack a display, a device, an account, a second person, or hands. Use the first of these that's possible, and hand over 4 for whatever it couldn't cover.

1. **Get access.** Look for a portable or container copy of the real software, a browser tool, an emulator, a headless mode, or a test account the user can provide.
2. **Build a strict stand-in.** Replace only the part you can't reach (sign-in, database, sensor) and run the real code through its real interface. Make it enforce the real rules; a permissive fake hides exactly the bugs that matter. Say what it can't cover.
3. **Check the logic in isolation:** calculations, simulations, round trips, thousands of random runs.
4. **Hand over the shortest possible test script:** numbered steps, what they should see, and what to send you if they don't. For physical work, this is the test piece.

Say which step each claim reached. Step 2 is "tested on a stand-in", 3 and 4 are "not verified", and none of them is "working".

## Fresh start

When setup, dependencies or packaging changed, and before a product's first release: put only the shipped files in a clean place, follow only the written instructions, and check that it works with no data and a clean log. Not needed for every small release. At any size, take your own test data out before handing over.

## Report honestly

- What was checked, how, and the numbers.
- What was found and fixed.
- What wasn't checked, why, and who can check it.
- If a test failed, say so with the output.
