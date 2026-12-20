# Design references

Use this file to collect websites JC shares for Swipe's creative direction. Add each URL when JC sends it. Reference collection can start during T2. T3 turns the useful observations into an original Swipe direction.

## Reference library

These are JC's notes from December 20, 2026. Site observations and implementation evidence can be added during Claude's review.

| Site | What JC likes | Focus for the review |
|---|---|---|
| [Limbo](https://www.limbo.works/) | One of JC's strongest references for the site's overall creative feel. | Study how type, composition, and pacing support that feel. Translate the qualities into a site built around Swipe's gesture. |
| [Dgrees Studio](https://dgrees.studio/) | Good idea and flow. The treatment feels a little too plain for Swipe. | Study section order and transitions between sections. |
| [Serious Business](https://serious.business/) | Fun tone and a strong landing animation. JC wants more animation across Swipe's experience. | Study the first-screen sequence and what the visitor sees while it plays. |
| [Non-Linear Studio](https://non-linear.studio/) | The spinning element stood out. The rest felt plain. | Study the role of the rotating element, including when it moves and how it draws attention. |
| [Phantom](https://www.phantom.land/) | The interactive Work section and its swipe-like behavior are especially compelling. | Study the Work interaction and how it fits into the page. Swipe's main site should still scroll vertically. |

## Review brief for Claude

Start with Limbo for overall creative direction and Phantom for interaction. Use Dgrees for page flow, Serious Business for the landing animation, and Non-Linear for the spinning element.

For each site, add:

- **URL and date reviewed.** Name the page or section studied.
- **What JC likes.** Preserve JC's description where available.
- **Content composition.** Record what the visitor sees first, how sections are ordered, how the copy is revealed, and where actions appear.
- **Motion and 3D.** Record what triggers the motion, what moves, how the interaction starts and ends, and how it changes on phone and desktop. Mark timing estimates as estimates.
- **Input and reduced motion.** Note observed behavior for touch, mouse, keyboard, and reduced motion where available.
- **Implementation evidence.** Label a technique as observed only when there is public evidence. Label other explanations as hypotheses.
- **Swipe takeaway.** Propose an original interaction or composition to try and link to any related study.

Bring the observations back for design with GPT-6.3 Astra. One concept to test is a small deck of cards using Swipe's company and product content. Explore what the first swipe reveals and how the deck hands off to normal vertical scrolling. Treat the deck as an option during design review.

## From references to studies

1. Compare the references and choose a few ideas that fit Swipe's approved content and playful opening.
2. Record the selected composition, type, palette, and motion direction in [creative-direction.md](creative-direction.md) for JC's approval.
3. Under `prototypes/`, give each original motion study or swipe-opening option its own folder and a README with launch steps. Use Swipe copy and original visuals.
4. Compare the prototypes on phone and laptop. Check touch, pointer, keyboard, and reduced motion. Use the results to choose the opening and decide whether Three.js is warranted.

## Live site review

Reviewed by Claude on December 20, 2026, following the [review plan](../handoff/plans/reference-site-review.md). This section incorporates the [follow-up corrections](../handoff/reviews/2026-12-20-reference-code-study.md#corrections-to-the-live-review). JC's notes above are unchanged.

**How to read this.** *Observed* means seen on the live page or read in its public code. *Estimated* means timing or size judged from captures. *Inferred* means a likely explanation without direct proof. Desktop is 1440 × 900 and phone is 375 × 812. Phone results use touch events in an emulated phone, so how a gesture feels in the hand still needs a real device. Load times come from one fast connection.

| Site | Page scrolls vertically | Reduced-motion setting | Keyboard |
|---|---|---|---|
| Limbo | Yes, throughout | No change observed | Links show focus. The menu icon was never reached with Tab |
| Phantom | Only on inner pages. The Work grid is one fixed screen | Work grid unchanged. About text appears at once instead of line by line | Arrow keys nudge the grid. Tab moves through projects and Enter opens the focused project |
| Dgrees | Yes, throughout | Handled in its code. Effect not tested | Header links are reachable but show no outline |
| Serious Business | Yes, throughout | Intro plays unchanged | Links are reachable but show no outline |
| Non-Linear | Yes, through a custom scroller | Opening and first scroll unchanged | Skip link and clear outlines. Arrow keys and Space move the page |

### Limbo

- **URL and viewport:** https://www.limbo.works/, home page, desktop and phone.
- **Interaction studied:** the opening logo, and how one section gives way to the next.
- **Composition (observed):** a nearly empty cream screen with the word "limbo" in tall letters rising from the bottom edge. Then a very large statement (220px on desktop), a short paragraph, a dark section, client work, and contact. Three colors carry the page: cream, sand and near-black.
- **Motion (observed):** scrolling stretches the logo upward and bends it into a striped arch. The arch returns as a small doorway that grows until it fills the screen and becomes the next section's background. This happens twice. In the dark section the sentences break into loose, drifting words. The last section ends in moving steps. The menu icon combines the arch and the steps.
- **Trigger and end:** scroll position drives the logo, doorways, and drifting words. The visitor sets the pace and can reverse it. The closing steps respond to the mouse wheel on wide screens and page scroll on narrow screens.
- **Scrolling and reading:** scrolling stays normal. The main statement holds still while it is read. The drifting words overlap, so that copy is hard to read once it breaks apart.
- **Load (estimated):** blank cream until about 3 to 4.5 seconds in the scripted runs, and under about 3 seconds in the normal browser.
- **Phone (observed):** the same sequence. The arch becomes tall and narrow and suits the screen well.
- **Evidence:** public code shows GSAP driving the words and Matter.js driving three small characters. Lottie is loaded. Claude found no use of it in the home-page animation and no Three.js.
- **Why it feels good (inferred):** one shape does every job: logo, transition, icon and ending.
- **Ideas for Swipe:**
  1. Give Swipe one shape that does every job. The pill-shaped track of the opening control is the natural candidate.
  2. When the swipe finishes, let the track grow until it becomes the next section.

### Phantom

- **URL and viewport:** https://www.phantom.land/, the Work view on the home page, plus one project and the About page. Desktop, with the Work view also on phone.
- **Interaction studied:** the Work grid.
- **Composition (observed):** Work is the home page. Project tiles sit on a grid that curves away at the edges, as if seen from inside a sphere. Navigation floats at the bottom, with a switch between grid and list.
- **Motion (observed):** dragging moves the grid in any direction. After release it keeps gliding, then settles at about 0.5 to 1 second (estimated). The tile under the pointer lights up in its own color. Choosing a tile fills the screen with that color, then opens the project.
- **Scrolling (observed):** the Work view is exactly one screen tall and has no vertical page scroll. The mouse wheel barely moved it. Project and About pages scroll vertically as usual. On phone, a vertical swipe moves the grid, not the page.
- **What this means:** copying the Work view directly would break JC's requirement for normal vertical scrolling. The feel can be borrowed. The page structure cannot.
- **Load (estimated):** name, then a short character animation, then the grid, usable at about 7 to 10 seconds on desktop and 6 to 7 on phone.
- **Evidence:** the grid is drawn on one full-screen canvas, and public code includes Three.js and GSAP.
- **Limit:** the cookie notice stayed open during testing and covered one corner.
- **Ideas for Swipe:**
  1. A deck that moves sideways only, with a short glide and a clear settle. Vertical swipes always scroll the page.
  2. Light each card with its own color as it comes to the front, and let that color lead into what it opens.

### Dgrees Studio

- **URL and viewport:** https://dgrees.studio/, home page, desktop and phone.
- **Interaction studied:** section order and the joins between sections.
- **Composition (observed):** a full-screen opening with one large statement over changing video, a short introduction, projects, approach, an orange full-screen statement, a dark section on judgment, expertise, insights, and a closing screen that is one large black disc reading "Let's Talk!".
- **Flow (observed):** most sections open with the same pattern: a large centered word with a small bracketed line under it. Thin rules separate projects. Full-screen color breaks up the pale sections.
- **Motion (observed):** in the approach section a pixel drawing stays centered while the text beside it moves on. The drawing changes into the next one in horizontal slices, so picture and point change together.
- **Scrolling and reading:** vertical and smoothed, with one idea per screen. The page is long, about 20,000px on desktop.
- **Phone (observed):** a loading bar for roughly 4.5 seconds (estimated), then the same order in one column with each drawing above its text.
- **Evidence:** WordPress, and the Lenis smooth-scroll library. The code contains reduced-motion rules.
- **Limit:** the site's bot protection blocked the scripted desktop and reduced-motion runs. Scripted access stopped there, and desktop was reviewed in a normal browser. Phone captures come from the one scripted run that loaded.
- **Ideas for Swipe:**
  1. Use a held card for After Class: it stays in place while Verify, Swipe and Show up scroll past, and its face changes with each step.
  2. Finish on one large, simple contact shape that echoes the opening.

### Serious Business

- **URL and viewport:** https://serious.business/, opening screen, desktop and phone.
- **Interaction studied:** the landing animation.
- **Sequence (timings estimated from captures about 0.15 seconds apart):**

| Time | What the visitor sees |
|---|---|
| 0 to 0.6s | Plain pink |
| 0.7 to 1.4s | A smiley rolls in from the left, and "SERIOUS" rises behind it |
| 1.4 to 2.4s | The smiley overshoots by half a turn and rolls back as "BUSINESS" rises. The name is complete |
| 2.4 to 3.1s | Hold |
| 3.1 to 3.5s | The smiley shrinks into the dot of the name as the name moves to the top |
| 3.5 to 4.2s | The description, buttons, a raised smiley coin and the cookie notice appear |

- **Trigger and end:** plays by itself on load. The name is readable at about 2.4 seconds. What the company does is readable at about 3.6 to 3.8 seconds.
- **After the intro (observed):** shading on the raised coin shifts with the pointer. The page then scrolls vertically, with color blocks for services. The rolling smiley returns in the footer.
- **Phone (observed):** the same intro at a similar pace. The cookie notice then covers the description.
- **Evidence:** public code includes GSAP, Three.js, Lottie and Lenis.
- **Ideas for Swipe:**
  1. One small character crosses the screen and leaves the name behind it. For Swipe, the round thumb could roll along its track, then come to rest at the start, ready to be swiped. The intro teaches the gesture.
  2. Show the approved headline at once and animate around it, so nobody waits to read.

### Non-Linear Studio

- **URL and viewport:** https://non-linear.studio/, home page, desktop and phone.
- **Interaction studied:** the spinning element in the opening.
- **Composition (observed):** a pale grey screen with "Non", "Linear" and "Studio" set at different angles. A thick grey 3D squiggle passes through the word "Linear", in front of some letters and behind others.
- **Motion:** the squiggle turns while idle, and dragging steers it. Claude confirmed the idle turn in a follow-up browser check. The hero code has no hover or scroll trigger for the turn.
- **Where it sends the eye (inferred):** to the middle of the name. It is the only solid object on a flat page.
- **Scrolling:** on desktop, a row of projects moves sideways while the visitor scrolls down. On phones and tablets it uses a horizontal swipe slider. Device detection can account for the desktop behavior in an emulated phone viewport.
- **Load (estimated):** grey until about 3 seconds, complete at about 4.5 seconds.
- **Phone (observed):** the squiggle is larger and still central.
- **Evidence:** the site uses Astro, Three.js, GSAP, and a custom scroller. The code has optional connections for Lenis. Claude did not find the library itself. The opening behaved the same with reduced motion on.
- **Ideas for Swipe:**
  1. Keep the opening card still until touched, then tilt it toward the thumb or pointer. Movement becomes a reply, which fits a company about a gesture.
  2. Let the card pass through the headline, in front of some letters and behind others, for depth without a full 3D scene.

### Handoff for Astra

**Strongest ideas**

- **Opening:** the control is the star. Combine Serious Business's rolling arrival with Limbo's growing shape: the thumb rolls in, rests, waits for the visitor, and the finished swipe opens the page.
- **Card deck:** take Phantom's glide, settle and color, limited to sideways movement. Test keeping Swipe's cards still until touched so the movement responds to the visitor.
- **Page composition:** Limbo's restraint (few colors, one shape, very large type), with Dgrees's steady rhythm of one idea per screen.

**Worth prototyping in T4, in this order**

1. **The track becomes the page.** The visitor drags the thumb along a pill. The track fills, grows past the screen edges, and becomes the background of "The idea". Success: it feels good in the hand, and the next section is readable within about half a second of release.
2. **The deck.** Three or four cards using approved Swipe content. The first swipe sends the top card away and reveals the next. The last card stays and the page scrolls on. Success: a vertical swipe that starts on a card always scrolls the page, and nobody has to finish the deck to continue.
3. **The held card.** One card stays in view through After Class's three steps. This is a section study and can wait until the opening is chosen.

**Rules the references suggest**

- Put the headline on screen first. In the scripted runs, every site took about 3 seconds or more to show its complete opening.
- Build reduced motion from the start. Most of these sites showed little or no change with it on.
- Give the swipe a visible button and arrow keys, with clear focus outlines.
- Keep every card's text in the page, so nothing depends on swiping.

**What the references could not answer**

- Whether visitors understand that they should swipe, and how hard or far feels right. Test on real phones.
- How a sideways deck behaves beside the browser's own back-swipe at the screen edge.
- Whether a laptop trackpad swipe should move the deck, or only dragging.
- How heavy motion runs on mid-range phones. Speed was not measured on any site.
- Whether Three.js is needed. Limbo reaches its feel with no sign of it, while Phantom and Non-Linear use it for real 3D. Prototypes 1 and 2 can be tried without it first. The decision stays with the design session.
- Swipe's own palette, type and logo shape.
