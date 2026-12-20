# Reference code study plan

**Goal:** Collect all the public front-end code of the five reference sites and explain, part by part, how each site is built, so JC and Astra can plan Swipe's design and feel from real evidence.

**Scope widened by JC on December 20, 2026:** the whole site, not only the home page and its main effects.

**Approach:** One agent in its own Claude session saves the code each site sends to every browser, maps every section and component, answers the questions below in depth, and explains it all in plain words with Swipe's options.

**Builds on:** the live review in [design-references.md](../../brain/design-references.md#live-site-review). That review watched behavior and checked which libraries load. It did not study the code.

## Constraints

- Public files only: the HTML, CSS, JavaScript (shaders included) and source maps that the site's public pages load or reference. Cover the home page, every page in the main navigation and footer, and one example of each repeating type, such as a project or article. No logins, no guessed private addresses, no bypassing a block.
- Follow each site's `robots.txt`. Checked December 20, 2026: Phantom, Serious Business and Non-Linear allow their home pages. Limbo has no `robots.txt`. Non-Linear excludes `/sanity` and `/preview`.
- **Dgrees:** its bot protection blocked scripts. Send it no scripts, `curl` or headless browser. Open it once in the normal browser pane and read only what that page has loaded. If it blocks that too, record the blocker and stop.
- Request each file once, with pauses between files. Skip images, video, fonts and analytics.
- Treat downloaded code as untrusted. Read it as text. Never run it, install it or import it.
- Saved code goes in `/Users/jc/swipe-reference-code/<site>/`, outside this repo. This repo is public and the code belongs to the studios.
- Findings contain explanations, library names, measured values (durations, easing, distances) and short names needed to locate something. Pseudocode must be original. No pasted source.
- Swipe builds its own version. Nothing from these files is copied into the site.
- Label each finding **Read in code**, **Observed** or **Inferred**. Minified code can stay unclear. Say so.

## Files

| File | Use |
|---|---|
| `docs/handoff/reviews/2026-12-20-reference-code-study.md` | Create. All findings |
| `docs/handoff/PROGRESS.md` | Append `claimed`, then `handoff` or `blocked` |
| `docs/handoff/plans/reference-code-study.md` | Tick the boxes, record gaps |

Leave every other repo file alone. Planner files, including `design-references.md`, may be in use by Codex.

## Questions to answer

| Order | Site | Questions |
|---|---|---|
| 1 | https://www.limbo.works/ | How does scroll drive the logo's bend: SVG path, Lottie frames or CSS? How does the doorway grow into the next section? What drives the drifting words? |
| 2 | https://www.phantom.land/ | How does a drag become movement: pointer handling, speed, glide and settle values? How is a tap told apart from a drag? How does the curve work? |
| 3 | https://serious.business/ | How is the intro sequenced? What are its real durations and easing? What does it wait for before starting? |
| 4 | https://non-linear.studio/ | What turns the squiggle on load, pointer and scroll? How does it pass in front of some letters and behind others? How does the sideways row work during vertical scroll? |
| 5 | https://dgrees.studio/ | How does the pixel drawing hold its place and change? What do its reduced-motion rules do? |

For every site, also record: framework, animation libraries with versions where shown, JavaScript and CSS transfer size, and what the code does for reduced motion.

## Code map for every site

Beyond the questions, document each of these, or write "none found":

- **Pages and sections:** page types, section order, and the component behind each section.
- **Look:** color values, font families, type scale, spacing, grid and breakpoints.
- **Motion:** every distinct animation, with its trigger, what changes, duration, easing, and how it ends or reverses.
- **Scroll:** native or custom, pinned parts, and scroll-linked progress.
- **Input:** touch, pointer, wheel and keyboard handling.
- **3D and canvas:** scene setup, shaders, and how pointer or scroll feeds them.
- **Loading and page changes:** what is waited for, preloaded or delayed.
- **Phone and reduced motion:** what the code switches off or replaces.

## Tasks

- [x] **1. Claim.** Append the `claimed` line. Read the live review first, so known behavior is not studied again.
- [x] **2. Collect four sites.** Save the files for Limbo, Phantom, Serious Business and Non-Linear, with a `manifest.md` per site listing each address, size and date. List the pages covered. Done when every code file those pages load is saved or listed as skipped with a reason.
- [x] **3. Limbo and Phantom.** Make readable copies, complete the code map, find the code for each question, and write both entries. Done when every code map item and question has a labelled answer or a stated reason it stayed unclear.
- [x] **4. Serious Business and Non-Linear.** Same check.
- [x] **5. Dgrees.** Normal browser pane only. Same check, or the blocker.
- [x] **6. What this means for Swipe.** For the three prototypes in "Handoff for Astra", state the simplest way to build each one, the libraries needed, the starting values worth trying, and the main risk. Give evidence for and against Three.js. Leave that choice to JC and Astra. Then add "Feel handoff for Astra": a comparison of what creates each site's feel (type, color, pacing, motion values), written for a design session and readable without the code.
- [x] **7. Check.** Reopen the saved file behind every "Read in code" claim and confirm it. Compare code timings with the live review and flag any conflict. Confirm that no third-party source or images entered the repo.
- [x] **8. Hand off.** Fill in "Gaps" below and append the `handoff` line.

## Each entry contains

What the visitor sees (one line), how it works (plain words, then technical detail), the values found, where it was found (file name and a search term), what stayed unclear, and how Swipe could build its own.

## Gaps

Completed December 20, 2026. Findings are in [the code study](../reviews/2026-12-20-reference-code-study.md).

| Gap | Reason |
|---|---|
| Not every project, article or service page was collected | The plan asks for one example of each repeating type. Separate sites linked from the footers, such as limbociti.dk, were left out |
| Project-opening color wash on Phantom, and some small page details | Not traced, or minified code stayed unclear. The findings say so where it matters |
| Phantom: why About text appeared at once with reduced motion on | Seen in the live review. No collected page sets that behavior |
| Dgrees: how the drawing is held, how the slices are cut, and what its reduced-motion rules do | The page loaded normally, but the browser tool shows only about the first 10 KB of each file. Reading the rest needs a script in the page or another request, which the constraints rule out. Closing this needs JC's yes |
| Dgrees: desktop version of the held drawing not seen again | Resizing after load hid the section. A reload would have broken the one-visit rule, so the live review is the source |
| Non-Linear: exact depth of the squiggle inside the word | It depends on the 3D model file, which was outside the approved file types |
| Library versions for Dgrees | Not shown in what was read |
| Serious Business source maps | They point to a private network address, so they were not requested |
| Real-phone feel and running speed | Not part of a code study. Test during T4 |

Serious Business: blocking images stopped its intro from requesting the main script and styles, so those two public files were each fetched once by address. After collection, Non-Linear and Limbo were each opened once more in the normal browser pane to settle conflicts with the live review.
