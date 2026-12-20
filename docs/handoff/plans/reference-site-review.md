# Reference-site review plan

**Goal:** Record how five reference sites behave, so JC and Astra can choose a creative direction for Swipe from evidence.

**Approach:** One agent reviews each live site in a browser, at desktop and phone sizes, in priority order. Findings go in `docs/brain/design-references.md` under "Live site review". Nothing is built here.

**Spec:** JC's review prompt of 2026-12-20, and the review brief in [design-references.md](../../brain/design-references.md).

## Constraints

- JC's original notes in `design-references.md` stay as written.
- Label every finding **Observed** (seen or read in the live page), **Estimated** (timing or size judged by eye), or **Inferred** (a likely explanation without direct proof).
- Viewports: desktop 1440 × 900, phone 375 × 812.
- Third-party screenshots stay out of this public repo. Describe what they show.
- Ideas for Swipe are original concepts. Final direction and the Three.js decision belong to the Astra session.

## Checklist for every site

- [x] First screen: what shows, in what order, when it is readable
- [x] The focus interaction: trigger, what moves, where it ends
- [x] Effect on vertical scrolling and reading
- [x] Phone layout, and what changes from desktop
- [x] Keyboard: can the main content and the focus interaction be reached with Tab and arrows
- [x] Reduced motion: does the page respond to the setting
- [x] Implementation evidence, only where it answers a question
- [x] One or two ideas worth testing for Swipe

**If a site fails:** reload once, then try the other viewport, then read its HTML. If the interaction still cannot be seen, record what was tried and the exact blocker, and move on.

**A site is complete when** its entry has a URL, viewports, the interaction, labelled evidence, limits, and at least one idea, or a concrete blocker.

## Tasks

| # | Site | Question to answer | Extra check |
|---|---|---|---|
| 1 | https://www.limbo.works/ | What creates the overall feel? | Type sizes and families, section order and pacing |
| 2 | https://www.phantom.land/ | How does the Work section respond to swiping, and how does it share the page with vertical scroll? | Drag, wheel and arrow keys inside Work |
| 3 | https://dgrees.studio/ | How does one section lead to the next? | What overlaps or pins during scroll |
| 4 | https://serious.business/ | What plays on load, and when can a visitor read? | Screens captured at intervals from load |
| 5 | https://non-linear.studio/ | What makes the element spin, and where does it send the eye? | Idle, scroll and pointer tested separately |
| 6 | Findings and handoff | Which ideas should Astra prototype first? | Strongest ideas for the opening, card deck and composition; open questions |

JC gets an update after task 2.

## Result

Completed December 20, 2026. All five sites have findings in [design-references.md](../../brain/design-references.md#live-site-review).

| Checklist gap | Reason |
|---|---|
| Dgrees: reduced motion not tested | Its bot protection blocked scripted runs, and the normal browser pane cannot switch that setting. Desktop was reviewed by hand |
| Phantom: project and About pages not checked on phone | The focus was the Work grid, which was checked on phone |
| Every site: feel on a real phone | Phone size and touch were emulated |

## Risks to watch

- An automated browser can mute or speed up animation. Confirm motion with two captures and scroll positions, not one screenshot.
- Phone size in a desktop browser is not a real touch screen. Say so wherever touch matters.
- A consent banner or loader can hide the first screen. Decline optional cookies and note the delay.

## Final check

Every URL in the table appears under "Live site review" with findings or a blocker, and JC's original table is unchanged.
