# Design: taste as a system

Taste is a set of decisions applied consistently. Write the decisions down as tokens and rules, then never deviate without a reason.

## 1. Tokens before components

One file holds every value; components reference tokens only.

- **Surfaces:** 3 or 4 levels (page, panel, raised, selected). Show elevation by lightness rather than drop shadows on dark UIs. Tint neutrals slightly toward one hue so greys don't look dead.
- **Text:** 4 levels (primary, secondary, tertiary, faint). Use faint only for axes, zeros and disabled states.
- **Colour:** use a perceptual space (OKLCH) so equal steps look equal.
  - Give each concept a fixed hue (for example CPU always blue, memory always violet).
  - Status colours (ok, warn, critical) are for status only.
  - One accent, for interaction and focus.
  - Diverging meaning (good to bad) gets a diverging scale that's distinct from the concept hues, with lightness steps so it survives colour blindness.
- **Type:** one face for words and one mono or tabular face for numbers, with tabular figures so columns never jitter. Use a small scale (micro, label, body, lead, stat, hero) and no other sizes.
- **Space:** a 4 px grid. **Radius:** 2 or 3 values. **Motion:** 120 to 200 ms, ease-out, transform and opacity only, and respect reduced-motion.

## 2. Anti-slop rules

- No decoration that carries no information: no gradients for mood, glow, glassmorphism, or "mission control" ornament.
- No generic hero copy and no emoji as icons. Use real icons where they exist (for example, extract an app's own icon) and a monogram fallback otherwise.
- No em dashes or en dashes in UI copy. Use plain verbs and say what happened and what to do next.
- No more than one primary action per region.
- No numbers without units or context ("12" means nothing; "12 switches/h" does).
- Don't blindly use a framework's default look. Make deliberate choices, or none.
- If a taste or anti-slop skill is available, load it and run its checks.

## 3. Showing data (Tufte, Few, Grafana practice)

- Maximise the share of ink that carries data. Sparklines are word-sized trends next to their number.
- Separate state panels (the value now) from trend panels (how it got here).
- For long ranges, draw the peak envelope behind the average so spikes aren't averaged away.
- Use small multiples over one crowded chart, and a fixed hue per series across every chart.
- Dim zeros. Give a number status colour only past a real limit.
- A score must show its composition (what it's made of) and its method (how it's computed), in one line of plain text.
- Charts need a hover readout with exact values.

## 4. Stability (the "it jumps" class of bugs)

Live interfaces fail here most, and users feel it immediately.

- **No layout shift from live values:** fixed heights for readouts, `white-space: nowrap`, reserved slots for changing numbers, and type that scales to the container (container queries) rather than wrapping.
- **Nothing reorders under the pointer:** hold the current order while hovering a live list.
- **One scroller:** the document doesn't scroll; the app shell does. Overlays (drawers, modals) sit over it, so there's never a second scrollbar next to the first. Reserve the scrollbar lane (`scrollbar-gutter: stable`) so it never covers content.
- **Class-name hygiene:** never use a data value as a bare CSS class (a section styled `chips` collides with the `.chips` component). Prefix it: `sect-chips`.
- **Overflow:** set `min-width: 0` on flex and grid children that hold text; ellipsis for one-line labels, with the full text on hover.

## 5. Every state, designed

For each screen, list and design: first run (no data yet), loading, normal, dense (lots of data), overflowing (long names, many items), stale (out of date, updating, with the old content kept readable and marked), error (what failed and what to do), and offline or missing dependency (the feature explains itself and the rest still works).

## 6. Copy

- Second person, present tense, short. "Nothing needs your attention." not "No alerts detected."
- Explain why a thing is empty and how to fill it.
- Write labels a non-expert understands, and put the jargon in hover text.
- AI-written text gets the same rules through its prompt: specific, grounded only in given facts, no greeting, no moralising, and a fixed format.

## 7. Desktop and app feel (when it's an app, not a site)

- A native window with its own icon and a title bar matching the theme; it remembers its size and position, and only one instance runs (opening it again focuses the window).
- The background work survives closing the window; delay start at sign-in so the machine can settle first.
- Make sure the UI can't serve stale cached assets after an update (revalidation headers).

## Gate checklist

- [ ] The token file exists; no raw values are left in components.
- [ ] Every colour has one meaning, written next to the token.
- [ ] The state list is done for each screen.
- [ ] Stress-tested with worst-case content (long, many, empty) at the real window size.
- [ ] Each design choice can be traced to a reference or principle.
