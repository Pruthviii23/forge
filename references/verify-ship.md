# Verify and ship

## Verify: observe, don't assume

**Run the real thing.**
- Start the app as the user would (the desktop window, not only a dev server). Look at it: take screenshots, at the user's actual window size.
- Use real data where possible; seed realistic data where not.
- Read the logs after each run, looking for errors and warnings.

**Measure the budgets.**
- The app's own CPU and memory at idle and under load, startup time, and response times of the main calls.
- Disk use and how it grows: per hour or day of use, what's pruned, and the steady-state size.
- Costs of expensive work, for example model calls: seconds per call and calls per hour.

**Break it on purpose.**
- Empty: first run, no data, a dependency missing (no model, no GPU, no network).
- Huge: long strings, many items, long ranges, worst-case values (for example the widest number that can appear).
- Small: the minimum window size, a narrow panel.
- Concurrent: a second instance, two requests at once, double clicks.
- Stale: an app update with cached assets, a day rolling over (are "today" keys dated?).
- Hostile: a cross-origin request to a local server, invalid input to every endpoint.

**Measure layout, don't eyeball it.** For "does it jump" or "does it overlap", measure with a script: element heights across all values, elements crossing the scrollbar lane, `scrollWidth > clientWidth`.

**Reproduce reported bugs under the user's conditions.** If it looks fine for you, find what differs: window size, data volume, cache, version. Stress that dimension until the bug appears, fix the cause, then re-run the same stress.

**Fresh-install test.** Copy the repository's tracked files to a clean folder, create a clean environment (a new virtualenv or container), run only the documented setup, start the app, and check that it serves, that the main views work on empty data, and that the log is clean.

**Report honestly.** Separate what was verified (and how) from what wasn't checked. Include the numbers. If a test failed, say so with the output.

## Privacy scan (before every commit and push)

Check what's staged and what's in history:

```bash
git status --short
git diff --cached --name-only | grep -Ei '^data/|\.db|\.log$|\.env|secret|token|cache/'   # expect nothing
git diff --cached | grep -niE '<your name>|<email>|<hostname>|C:\\Users\\<you>|/home/<you>'  # expect nothing
git log --all --name-only --pretty=format: | sort -u | grep -Ei '^data/|\.db|\.env'          # expect nothing
```

- Runtime data lives in one ignored folder, ignored before the first commit.
- Built-in rule and data files contain general knowledge only, nothing from the user's own activity.
- Mention that commit author emails are public, and how to use a noreply address, without changing the user's git config unasked.

## Release ritual

1. **Version bump** (semantic: patch for fixes, minor for features).
2. **Commit message as release notes:** a title line, then bullets of what changed and why, fixes called out.
3. **Tag** (`vX.Y.Z`, annotated) and push the branch and the tag, only when the user has asked to push.
4. **Write the commit message to a file** and use `git commit -F`. Shell quoting breaks multi-line messages, especially in PowerShell.
5. **Check after pushing:** `git log --oneline -3`, `git ls-remote --tags origin`, and that the working tree is clean.
6. If a step fails midway (for example a tag lands on the wrong commit), fix it immediately and tell the user what happened.

## Setup that a stranger can follow

- **One-step path:** a double-click script (`setup.cmd`, `setup.sh`) that checks the prerequisites (and says exactly how to get missing ones), installs dependencies, fetches optional assets (models) with a skip flag, creates shortcuts or services, and launches. It's idempotent, so running it again is safe.
- **README structure:**
  1. What it is, in three lines, plus its promises (local only, what it never stores, what it costs)
  2. **Setup, the easy way:** four or five numbered steps for a non-technical person, then how to close, update and remove it
  3. **Setup in detail:** requirements table with why each is needed, what the setup script does, manual steps, how it runs, settings, data and storage table, troubleshooting
  4. Features, each with its method and sources
  5. Architecture diagram and "add one in one file" examples for each seam
  6. Design rationale with references
  7. Data and privacy
  8. The "later" list
