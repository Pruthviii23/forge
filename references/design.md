# Design: taste as a system

Taste is a set of decisions applied consistently. Write the decisions down as tokens and rules, then never deviate without a reason.

What to read: **with a screen or page,** sections 1 to 5 and 8, plus 7 for charts. **Without one,** 1, 4 and 6. Scale it: a personal script's UI needs a font, a few colours and good states, not a design system.

## 1. Directions before drawing

When how it looks or feels is part of the job:

1. Collect references first (`research.md`). If the user shared images, videos or sites, extract measured values from them; use a style-extraction skill such as `design-dna` if it's installed.
2. **Name the default first.** Write down the look everything in this category has, and your own first idea; they're usually the same. Keep what people need to recognise and use the thing (Christmas, on a Secret Santa page). The rest isn't a direction.
3. Offer two or three directions that differ in idea, not only in colour. Name each after a thing in the world, not a mood ("the newspaper notice", not "warm and calm"). Give its signature move, what it never does, and what it costs, including who must draw, photograph or record it. Make at least one bolder than you expect them to pick. Sketch them if that's cheap.
4. Recommend one and let the user pick. If they said "you decide" or "just build it", pick one, say why, name the others in a line, and carry on.
5. Commit. A direction applied halfway is what generic looks like. When the direction and a default below disagree, the direction wins; access never gives way.

## 2. Tokens before components

One place holds every value; components reference tokens only, and raw values don't appear elsewhere.

**Decide these for anything:**
- **Composition:** what's biggest, what's seen first, what's left out.
- **Pictures and sound:** what they show and who makes them. If nobody can, choose a direction that doesn't need them.
- **Type:** faces with roles and a few sizes that suit the direction. A story or poster may need one huge and one tiny.
- **Colour:** whether it carries meaning, mood or character.
- **Voice:** three sample lines.

**Defaults for tools people work in** (apps, dashboards, admin), not for stories, games, instruments, campaigns or a public website:
- **Surfaces:** 3 or 4 levels (page, panel, raised, selected). On dark UIs show elevation by lightness rather than drop shadows. Tint neutrals slightly toward one hue so greys don't look dead.
- **Text:** up to 4 levels (primary, secondary, tertiary, faint).
- **Colour is meaning:** a perceptual space (OKLCH) so equal steps look equal; a fixed hue per concept; status colours (ok, warn, critical) for status only; one accent, for interaction and focus. A good-to-bad scale is distinct from the concept hues and has lightness steps, so it survives colour blindness.
- **Type:** tabular figures wherever numbers line up or change, and a small scale (micro, label, body, lead, stat, hero) with no other sizes.
- **Space:** one grid, such as 4 px. **Radius:** 2 or 3 values. **Motion:** 120 to 200 ms, ease-out, transform and opacity only.

Expressive motion is fine where it's the point. All motion respects reduced-motion. In a project that already has a design system, use its tokens and components.

## 3. Anti-slop rules

- No decoration without a reason: no gradients for mood, glow, glassmorphism or "mission control" ornament unless the chosen direction calls for it and you can say why.
- No generic hero copy and no emoji as icons. Use real icons where they exist and a simple fallback otherwise.
- "Fun" has a stock look too: thick black outlines, hard offset shadows, tilted cards, everything moving. Get the energy from the subject.
- No more than one primary action per region.
- No numbers without units or context ("12" means nothing; "12 switches/h" does).
- House style: no em dashes or en dashes in UI copy.
- If a design, taste, accessibility or critique skill is available, load it here and run its checks.

**The swap test:** put its closest competitor's name and logo on it. If nothing feels wrong, it isn't designed yet.

## 4. Every state, designed

List the states before drawing the main one. For a screen: first run (no data yet), loading, normal, dense, overflowing (long names, many items), stale (out of date, updating, with the old content kept readable and marked), error (what failed and what to do), offline or missing dependency (the feature explains itself and the rest still works), and not allowed.

For anything else, ask what the equivalents are: a game's failure and pause, a command's empty result, a device's low battery, each role on a shared page.

## 5. Words and access

- In a tool: second person, present tense, short. "Nothing needs your attention." not "No alerts detected." Elsewhere, the voice you chose with the direction.
- Say what happened and what to do next. Explain why a thing is empty and how to fill it.
- Labels a non-expert understands; jargon goes in hover text or a glossary.
- AI-written text gets the same rules through its prompt: specific, grounded only in given facts, no greeting, no moralising, and a fixed format.
- **Access is part of done:** everything works by keyboard with a visible focus, text contrast is at least 4.5:1 (3:1 for large text and controls), controls have names a screen reader can say, touch targets are at least 24 px and ideally 44 (about 2 cm for young children), and nothing relies on colour alone.

## 6. Interfaces that aren't screens

For these, a direction is one real task written out: the command as typed, the calling code, the first paragraph, the way it sits in the hand. Show two or three and let the user pick by reading.

- **Commands:** predictable verbs and flags, the common case needs none, `--help` shows a real example, errors name the fix.
- **APIs and libraries:** the usage example comes first. Decide vocabulary, argument order, data shape and error form once. The right way is the easy way, and errors say which input was wrong. The states are the inputs.
- **Documents:** headings that carry the argument by themselves, one idea per section, the answer first. For print, design for the paper: true scale, margins, page breaks, greyscale.
- **Games and art:** a palette with a source, shading and line rules, silhouettes that read at a distance, and a look-dev scene to judge each asset alone.
- **Physical things:** how the hand meets it, visible order of assembly, parts that only fit the right way round, wear where it can be replaced.
- **Automations:** quiet when it works, one clear message when it doesn't, with the next step, and something that notices when it stops running.
- **Devices:** state readable at a glance, no test mode that can be left on, a note for whoever minds it.

## 7. Charts and data (Tufte, Few, Grafana practice)

If a data-visualisation skill is available, use it for the charts and keep these as the check.

- Maximise the share of ink that carries data. Sparklines are word-sized trends next to their number.
- Separate state panels (the value now) from trend panels (how it got here).
- For long ranges, draw the peak envelope behind the average so spikes aren't averaged away.
- Use small multiples over one crowded chart, and a fixed hue per series across every chart.
- Dim zeros; keep the faintest text level for axes, zeros and disabled states. Give a number status colour only past a real limit.
- A score must show its composition and its method, in one line of plain text.
- Interactive charts need a readout with exact values.

## 8. App screens: stability and desktop feel

**Stability (the "it jumps" class of bugs), for every app or site.** Live interfaces fail here most, and users feel it immediately.
- No layout shift from live values: fixed heights for readouts, `white-space: nowrap`, reserved slots for changing numbers, and type that scales to the container rather than wrapping.
- Nothing reorders under the pointer: hold the current order while the user is hovering or focused in a live list.
- One scroller: the shell scrolls and the document doesn't. Overlays sit over it, so there's never a second scrollbar. Reserve the lane with `scrollbar-gutter: stable`.
- Overflow: `min-width: 0` on flex and grid children that hold text; ellipsis for one-line labels, with the full text on hover.
- Never use a data value as a bare CSS class; prefix it (`sect-chips`), or it will one day collide with a component.

**Desktop feel, for native windows.**
- A native window with its own icon and a title bar matching the theme. It remembers its size and position, and opening it again focuses the one already running.
- Background work survives closing the window; delay start at sign-in so the machine can settle first.
- Make sure the UI can't serve stale cached assets after an update.

## Before you leave this phase

Look at the first real screen, page or object beside its reference. Did the signature move survive? Redo the blandest part. Then run the swap test.
