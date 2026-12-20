# Build method

How the build plan (T6) is phased and how the engineer runs it. JC asked for the workflow from the capstone's UI rebuild: foundation first, then one part at a time, each finished before the next depends on it.

## Rules for the phases

1. **Foundation first.** Phase 0 builds what every section shares. Sections use it and never invent their own version.
2. **One part per phase.** A phase delivers a whole working part: copy, layout, motion, phone and laptop, keyboard, tests.
3. **Every phase has an exit check** someone can run, written before the phase starts.
4. **Name what each phase needs and what it provides.** Phases that edit the same file run in order. Phases with separate files may run in parallel.
5. **One owner for each shared thing.** Colors, type, the swipe control and the page's section order each live in one file.
6. **Finished parts stay finished.** Every phase reruns all earlier checks and compares screenshots, so a change to one section cannot quietly alter another.
7. **Each phase closes with a short record:** what was built, what differs from the plan, what is left. Save it as `docs/handoff/plans/phase-N-record.md`.

## What the capstone taught

| What happened | What we do here |
|---|---|
| Accessibility was audited in the last phase and turned up 291 known findings | Accessibility and phone-width checks exist in Phase 0 and pass in every phase |
| Nearly every change touched the same few files, so nothing could run in parallel | Each section gets its own files |
| A late phase grew until it was the largest | Size each phase before it starts, and split one that outgrows a single plan |
| The backend was planned as its own track after the screens | Decide in T5 whether there is a backend at all |
| A branch switch overwrote uncommitted docs | Commit docs on the task branch before switching |

## Draft phases

A starting point for the planner. T3 and T4 may change it.

| Phase | Builds | Needs | Exit check |
|---|---|---|---|
| 0. Foundation | Project setup, colors and type, page shell, shared button and section parts, test setup, screenshot baseline | T5 | An empty page with every section in order passes all checks on phone and laptop |
| 1. Opening | The swipe control and the first screen | 0, T4 | A visitor gets past it by touch, mouse, keyboard and the plain button, with reduced motion on and off |
| 2. Swipe story | The idea, and what comes next | 0 | Copy matches the brain word for word |
| 3. After Class | Product section and waitlist link | 0, product images | The link opens the live waitlist and the "In development" label shows |
| 4. People and contact | Team, contact, footer | 0, photos | Titles match the brain and the email link works |
| 5. Legal | Privacy and Terms pages | 0, T10 | Both open from the footer |
| 6. Whole site | Transitions between sections, speed, link previews, full walkthrough | 1 to 5 | The full visit works start to finish on a real phone and a laptop |

After Phase 0, phases 2 to 5 use separate files and can run in any order. If swiping carries past the opening (open in T3), the swipe control moves into Phase 0.

**Backend:** the content so far needs none. The waitlist lives on After Class's site and contact is an email link. A contact form or a Swipe waitlist would add one, as its own phase after 0.

## Running a phase

1. The planner writes the phase plan with `writing-plans`: files, names, tests, exit check.
2. The engineer runs it with `subagent-driven-development`, one implementer at a time, with a review after each task.
3. The engineer runs the exit check and all earlier checks, writes the record, and logs `handoff`.
4. The planner checks the result against the brain. JC approves before the next dependent phase starts.
