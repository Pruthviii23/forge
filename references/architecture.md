# Architecture: seams where change is named, nothing where it isn't

"Architecture" here means the structure of whatever you're making: modules and data, the outline of a document, the frame and joints of an object.

## YAGNI, applied

Build what the current request needs. Before adding anything, ask: *what in the request, the constraints or the research makes this necessary now?*

YAGNI cuts what nobody needs. It never cuts a step the job can't work without: a push with no pull is unfinished, not lean (`grill.md`, "map the whole job").

Cut on sight:
- settings for values nobody has asked to change
- abstraction layers with one implementation and no named axis of change
- "plugin systems" for things that will only ever have one kind
- generic frameworks wrapping one use
- future features, half-built "for later"
- services, queues or databases where a function, a file or SQLite would do
- error handling for cases that cannot happen; validate at boundaries (user input, external APIs, files) and trust internal code, except around the worst outcome, which gets a second guard that holds when the first is wrong
- a dependency for something twenty clear lines would do (but never hand-write crypto, auth, time-zone maths or parsers for untrusted input)

Write cut ideas on the "later" list, so they're remembered without being built.

## Seams: the justified exception

No named growth? Skip to "Decide these up front".

A **seam** is a place where the system is designed to be extended. Build one only when the user names an axis of change, or the request already contains two of a kind (data sources, panels, rules, integrations, targets).

A good seam has:

1. **One small contract:** a base class, interface, schema or standard connection with the fewest parts its real implementations need.
2. **Cheap additions:** drop a file in a folder and it's picked up, or add one line to an explicit list. In a small project the one-line list is often clearer. Never several edits in several places.
3. **Two real implementations immediately.** The second one tests whether the contract is right; a seam with one implementation is a guess. If the others are for later, prove the contract in the tests with the named kind that differs most from the first; an easy one fits anything. Don't ship a feature nobody wants yet to satisfy this rule.
4. **Contained failure:** one optional implementation failing (a collector, a panel) doesn't take down the rest, and the gap shows in the result, not only in a log. If the result is wrong without it (a total, a permission check, a saved record), stop, undo and say so instead.
5. **A documented example:** "add one in one file", with the shortest working sample.

### Seam patterns that work

| Pattern | Use when | Shape |
| --- | --- | --- |
| **Producer/consumer** | Many sources of data, many uses of it | Producers emit; something fans out; consumers read and store. Neither knows the other. |
| **Generic schema, generic renderer** | Many kinds of things shown or exported one way | Each producer returns the same schema; the renderer never knows which one made it. A new producer needs no renderer code. |
| **Rules as data** | Classification, scoring, policies, content or levels that will grow | A data file of rules plus a small engine. Growing coverage means editing data, not code. |
| **Layered precedence** | Several sources of truth with different authority | Explicit order, for example: the user's own choices > their config > built-in rules > model guess > neutral default. Write the order down in the code and the docs. |
| **Registry of actions** | Something that can trigger side effects | The trusted side registers what can be done and hands out opaque ids; the client can only ask for registered ids. Never execute commands built from client input. |
| **Panel/module registry** | A UI that will gain sections | `{id, area, order, mount}` modules in a list; layout areas assigned by name; unknown areas get a sensible default. |
| **Adapter at the edge** | An outside service, device or vendor you may swap or can't reach in tests | Your code speaks its own small interface; one file translates. A test stand-in is a natural second implementation. |
| **Same planner, many outputs** | One plan shown as an app, a PDF, a cut list | Compute once into plain data; each output only formats it. |

Over-engineering shows as contract methods no implementation uses, options that duplicate editing one obvious line, and layers that only pass data through.

## Working inside an existing codebase

The architecture is already decided, and consistency is worth more than your preference. Read the conventions, the tests and the last few related changes first. Match them, even where you'd have chosen differently. If the existing shape truly can't carry the feature, say so with the reason and the smallest change that would fix it, and let the user decide. Keep refactoring separate from the feature.

## Decide these up front

- **What's hard to undo.** Stored data formats, ids, public interfaces, auth, hosting, purchased parts, first cuts. Spend your thinking here, and leave easy-to-change things for later.
- **The worst outcome.** Name it, then what prevents it, then how you'll test that. "The organiser could see everyone's secret" leads to encryption; "it deletes the wrong folder" leads to a preview and a trash folder. If two worst outcomes conflict, say how you settled it.
- **Twice, halfway, at once.** For anything that changes data, money or the outside world: what happens if it runs again, stops in the middle, or overlaps with another run? These are design answers (a unique key, one transaction, a lock), and finding them during testing means a redesign.
- **Data model and lifecycle:** what's stored, in what shape, where, retention, backup, how it migrates when the shape changes, and what's never stored. Keep runtime data outside the source tree, or in one folder ignored before the first commit.
- **Privacy and security:**
  - local-only by default; bind local servers to localhost and check Host and Origin
  - when it isn't local, decide who may do what, and enforce it on the server, never only in the UI
  - if it holds other people's data, especially children, health or location: find which law applies and what's due before the first real user, pilots included
  - no personal data in URLs, logs or the repository; secrets in the environment or a secret store
  - few, well-maintained dependencies, pinned with a lockfile, with licences you can ship
- **Budgets:** the numbers that matter for this kind of build (`deliverables.md`) and how you'll measure them. Mark which are **real limits** (the user would feel it) and which are **guard rails** (a proxy that warns you, like a triangle or line count). A guard rail can move with a written reason; a real limit moves only if the user agrees.
- **Expensive work,** such as model calls, paid APIs or long builds:
  - gate it on change (only redo work whose inputs moved)
  - cap the work per cycle
  - skip it under load or when nobody is waiting
  - cache decisions so each thing is judged once
  - constrain the output (a schema) where you parse it
- **Process model:** what must keep running versus what's just a view, so closing the view never loses data.
- **Single source of truth per concern:** one range helper, one staleness rule, one formatter, one dimension table, used everywhere, so two paths can't drift.
- **Side effects** go through a registry or another validated path.
