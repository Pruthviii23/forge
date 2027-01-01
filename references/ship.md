# Ship: put it in someone's hands

Use the parts that match the deliverable, and say in a line which parts don't apply.

| Deliverable | Shipping means |
| --- | --- |
| Repository or installable app | Privacy scan, README, and the release ritual at product size |
| Package on a registry | The above, plus a dry run of the publish; the user runs the real one, because a published version can't be reused |
| Service, website or infrastructure | The above, plus a deploy with a health check and a tested way back |
| Hosted page or artifact | Publish, set who can see and edit, give a short test for a second person |
| Analysis or recurring report | The report as its reader opens it, the rerun command, where each number comes from |
| Document, deck or print | Final export looked at page by page, the format they'll send, an editable source |
| Physical build or device | Drawings, parts list, steps, safety notes, measured and assumed values |
| Change to someone else's codebase | A branch or pull request in their format, with how to test it |

## Before anything leaves the machine

**Permission.** Commit, push, publish, deploy and send only as agreed. If people are already using it, confirm before changing what they see, and say what will change for them. Before an irreversible step (a migration, an email, a deletion, a purchase), say what it is and wait for a yes.

**Privacy scan.** In a git repository, run the bundled script from the project folder before every commit and every push:

```bash
sh <forge skill folder>/scripts/privacy-scan.sh            # staged changes, plus commits not yet on any remote
sh <forge skill folder>/scripts/privacy-scan.sh --history  # every commit; use before a first push or going public
```

From PowerShell, run it through Git's own shell: `git -c "alias.scan=!sh '<forge skill folder>/scripts/privacy-scan.sh'" scan` (add `--history` at the end for the full check).

It lists **BLOCK** items (keys, credentials, private files) and **REVIEW** items (possible hard-coded secrets, data files, photos, the user's name, email and home path). It exits with 1 on BLOCK. Exit 2, or any error, means not scanned, never clean. If a BLOCK item looks harmless, such as a test fixture, show the user and let them decide. Read the REVIEW items yourself; an author name in a licence is fine and a home path in a config isn't. If `gitleaks` is installed, run that as well.

- A secret that was ever pushed is compromised. Replace it first, then clean up.
- Outside git, check by hand: document metadata, photo locations, comments and tracked changes, sample data, screenshots with names in them.
- Built-in rule and data files contain general knowledge only, nothing from the user's own activity.
- Commit author emails are public. Mention it, and how to use a noreply address, without changing the user's git config unasked.

## Release ritual (repositories, product size)

1. **Version bump:** patch for fixes, minor for features, major for anything that breaks existing users.
2. **Commit message as release notes:** a title line, then what changed and why, fixes called out, breaking changes first.
3. **Write the message to a file** and use `git commit -F`. Shell quoting breaks multi-line messages, especially in PowerShell.
4. **Tag** (`vX.Y.Z`, annotated). Push the branch and the tag only when asked to push.
5. **Check after pushing:** `git log --oneline -3`, `git ls-remote --tags origin`, and a clean working tree.
6. If a step fails midway, fix it at once and tell the user what happened.

Tool size: a meaningful commit is enough. Tag only if someone needs to refer to a version.

**Going live:** know the way back, and what would make you take it, and test it once. Going back restores code, not data, so change stored data and public interfaces in steps both versions can use: add, copy, switch, and remove in a later release. Release to a few people first when you can, and check the live environment afterwards.

## Setup and README

Write for the person who'll set it up. Test the steps as written.

| Size | What to give |
| --- | --- |
| Tool | What it does, how to run it, one example, where its data lives, the "later" list |
| Product | One-step setup plus everything below |

**One-step setup:** one command or a double-click script that checks prerequisites (and says exactly how to get missing ones), installs what's needed, offers to skip large optional downloads, and launches. Running it twice is safe.

**Product README:**
1. What it is, in three lines, plus its promises (what stays local, what it never stores, what it costs)
2. Setup, the easy way: four or five steps for a non-technical person, then how to update and remove it
3. Setup in detail: requirements and why, manual steps, settings, where data lives, troubleshooting
4. Features, each with its method and sources
5. Architecture diagram, and "add one in one file" for each seam
6. Design rationale with references
7. Data and privacy
8. The "later" list

For a library: usage example, install, rules to know, functions, errors, and when to use something else. Skip the rest.

## The last message

If it isn't live until the user acts, open with that: "You don't have backups yet. Step 5 turns them on."

Work through the last line of forge's definition of done, with the assumptions you made for the user near the top, biggest first; it may be the only thing they read. Keep it short: they should be able to act on it without scrolling.
