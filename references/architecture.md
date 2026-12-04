# Architecture: seams where change is named, nothing where it isn't

## YAGNI, applied

Build what the current request needs. Before adding anything, ask: *what in the request, the constraints or the research makes this necessary now?*

Cut on sight:
- settings for values nobody has asked to change
- abstraction layers with one implementation and no named axis of change
- "plugin systems" for things that will only ever have one kind
- generic frameworks wrapping one use
- future features, half-built "for later"
- error handling for cases that cannot happen; validate at boundaries (user input, external APIs, files), trust internal code

Write cut ideas in the README's "later" list, so they're remembered without being built.

## Seams: the justified exception

A **seam** is a place where the system is designed to be extended. Build one only when the user names an axis of change, or the domain obviously multiplies (many data sources, panels, rules, integrations, targets).

A good seam has:

1. **One small contract:** a base class, interface or schema with the fewest methods that its real implementations need.
2. **Discovery:** drop a file in a folder and it's picked up. Adding one never means editing a central list. (If a central list is unavoidable, it's one line.)
3. **Two real implementations immediately.** The second one tests whether the contract is right; a seam with one implementation is a guess.
4. **Isolation:** one implementation failing is logged and skipped; it never takes the system down.
5. **A documented example** in the README: "add one in one file", with the shortest working sample.

### Seam patterns that work

| Pattern | Use when | Shape |
| --- | --- | --- |
| **Producer/consumer** | Many sources of data, many analyses of it | Producers emit samples; a bus fans out; consumers read the bus and store. Neither knows the other. |
| **Generic schema, generic renderer** | Many kinds of things shown in one UI | Each producer returns the same schema (groups, items, sections, actions); the UI renders the schema and never knows which producer made it. A new producer needs no UI code. |
| **Rules as data** | Classification, scoring, policies that will grow | A data file (TOML, JSON) of rules plus a small engine. Growing coverage means editing data, not code. |
| **Layered precedence** | Several sources of truth with different authority | Explicit order, for example: the user's own choices > their config > built-in rules > model guess > neutral default. Write the order down in the code and the docs. |
| **Registry of actions** | A UI that can trigger side effects | The server registers what can be done and hands the UI opaque ids; the UI can only ask for registered ids. Never execute commands built from client input. |
| **Panel/module registry** | A UI that will gain sections | `{id, area, order, mount}` modules in a list; layout areas assigned by name; unknown areas get a sensible default. |

### Over-engineering smells

- A seam nobody asked for, or an axis that has had one implementation for a long time.
- A contract with methods no implementation uses.
- Config options that duplicate what editing one obvious line would do.
- Layers that only pass data through.

## Decide these up front

- **Data model and lifecycle:** what's stored, in what shape, where, retention, and what's never stored. Keep runtime data in one ignored folder (for example `data/`) and ignore it in version control before the first commit.
- **Privacy:** local-only by default; bind servers to localhost; check Host and Origin on any local HTTP server; no personal data in URLs, logs or the repository.
- **Budgets:** target CPU, memory, latency and disk numbers; plan how to measure them (the app can report its own cost).
- **Expensive work, for example AI calls:**
  - gate it on change (only redo work whose inputs moved, a staleness rule)
  - cap the work per cycle
  - skip it under load or when the user is away
  - cache decisions so each thing is judged once
  - constrain model output (JSON schema) where you parse it
- **Process model:** what must keep running (a background service) versus what's just a view (a window), so closing the view never loses data.
- **Single source of truth per concern:** one range helper, one staleness rule, one formatter, used everywhere, so two code paths can't drift.

## Gate checklist

- [ ] Each seam is named with the request phrase that justifies it, and has two implementations.
- [ ] Nothing speculative remains; cuts are in the "later" list.
- [ ] The data model, retention and privacy boundaries are written down.
- [ ] Budget numbers are set and a way to measure them exists.
- [ ] Side effects go through a registry or validated server-side path.
