# Reference code study

Findings from Claude's December 20, 2026 review of public code for four reference sites, with browser observations for Dgrees. This follows the [plan](../plans/reference-code-study.md) and adds to the [live review](../../brain/design-references.md#live-site-review).

**Coverage:** for Limbo, Phantom, Serious Business and Non-Linear, the home page, the pages in the main menu and footer, and one example of each repeating type. Each `manifest.md` lists the pages. Dgrees was viewed on its home page only, as the plan requires.

**For a design session, start with the [Feel handoff](#feel-handoff-for-astra).** It can be read without the code.

## Labels

- **Read in code:** found in a saved file and reopened afterwards to confirm. The [evidence index](#evidence-index) gives the file and a search term.
- **Observed:** seen on the live page, in this study or the live review.
- **Inferred:** a conclusion or calculation, not stated directly by the code.

The saved code is in `/Users/jc/swipe-reference-code/<site>/`, with a `manifest.md` for each site. It is third-party work, so it stays out of this repo and Swipe copies none of it.

## Main findings

1. **Limbo's bend is plain web layout.** Four flat drawings are stretched and rotated as the visitor scrolls. The home page code never calls Lottie, and it has no 3D library.
2. **Phantom's grid is flat.** The curve is a lens effect applied to the finished picture. The glide is one short rule: carry on at the last drag speed and lose about 7% of it every frame.
3. **Serious Business finishes its name in 2.26 seconds**, then waits for its main code, styles and 3D coin. The real load hides behind the intro.
4. **Non-Linear's squiggle never stops turning on its own.** Dragging it past 45 degrees changes the whole scene. This corrects the live review.
5. **Non-Linear also has the most useful code for Swipe's deck:** a sideways slider that leaves vertical swipes to the page.
6. **None of the four collected sites reduces its main motion** for visitors who ask for less.
7. **Phantom's contact page has a pill-shaped track with a round thumb**, close to Swipe's opening control. Its measurements are in [the inner pages section](#a-pill-track-with-a-thumb).

## Corrections to the live review

These observations correct the initial live review:

| Live review said | What the code and a second look show |
|---|---|
| Non-Linear's squiggle turns once, then stops. Pointer and scroll turn it | It turns constantly while idle, and dragging steers it. The hero code has no scroll or hover link for rotation. Screenshots 2 seconds apart with no input showed it turning |
| Non-Linear's project row moving on scroll "worked with touch too" | On phones and tablets the code switches to a slider the visitor swipes sideways. It picks by device name, so an emulated phone may have received the desktop version (inferred) |
| Limbo's drifting words keep moving by themselves | Scroll position sets them. Screenshots 3 seconds apart with no scrolling were identical |
| Matter.js probably drives Limbo's words | It drives three small characters. GSAP drives the words |
| Limbo's closing steps move by themselves | The mouse wheel moves them on wide screens, and page scroll moves them on narrow ones |
| Phantom's arrow keys move between projects | Arrow keys nudge the grid. Tab moves from project to project and Enter opens one |
| Non-Linear uses Lenis | The code has optional connections for Lenis, but the library itself was not found and the page starts its own scroller |
| Serious Business's smiley "rolls on" | It rolls half a turn too far, then rolls back to its place |

The timings agree with the live review. Its Serious Business times run about 0.35 seconds later than the code, which fits page load. Its 0.5 to 1 second estimate for Phantom's glide matches the calculation below.

## Site facts

Sizes are what one desktop load transferred, with images, video, fonts and visitor tracking left out. Real visits download more.

| Site | Built with | Animation libraries | JavaScript | CSS |
|---|---|---|---|---|
| Limbo | Nuxt 2 with Vue, Prismic content | GSAP and ScrollTrigger 3.14.2, SplitText, Matter.js 0.18.0, Lottie 5.9.1 (loaded, no use found) | 377 KB | Inside the HTML and JavaScript |
| Phantom | Next.js with React, Prismic content | Three.js r175 through React Three Fiber, GSAP 3.14.2, Motion, Lenis 1.3.17 | 553 KB | 25 KB |
| Serious Business | WordPress, custom theme | GSAP 3.12.5, Three.js r164, Lottie 5.12.2, Lenis 1.1.9, plus its own small intro engine | 377 KB | 29 KB |
| Non-Linear | Astro 5.12.0 | GSAP 3.15.0, Three.js r178, and its own smooth scroller | 386 KB | Inside the HTML |
| Dgrees | WordPress, custom theme | Lenis, and probably GSAP (inferred). Versions not shown | Not measured | Not measured |

### Reduced motion

| Site | What the code does |
|---|---|
| Limbo | Nothing found in any saved file (read in code) |
| Phantom | The Motion library can respond to the setting, but its default is "never" and no collected page changes that (read in code). The live review saw About text appear at once with the setting on. The code does not explain that |
| Serious Business | Nothing in its own code. One article page includes WordPress's standard image styles, which do respect the setting (read in code) |
| Non-Linear | Its slider drops the easing, and the cookie window drops its transition. The squiggle and the pinned row ignore the setting (read in code) |
| Dgrees | Unclear. See [Dgrees](#dgrees-studio) |

## Limbo

### How does scroll bend the logo?

**What the visitor sees:** the logo stretches up, bends over, and becomes a striped arch.

**How it works (read in code).** The logo is four SVG drawings: a foot, a striped leg used twice, a striped arc and a top cap. The block is two screens tall and its contents stay fixed for one screen of scrolling. On every scroll event the code works out how far along the visitor is, eases that number, and splits it into four stages:

1. The cap and first leg slide up into place. The leg runs off the bottom of the screen.
2. The first leg stretches upward. This is a vertical scale from its bottom edge.
3. The arc turns from −180 to 0 degrees inside a box that hides its lower half, so it appears to grow over the top. The cap rides its end.
4. The second leg stretches down the other side.

During the last fifth, the bottom of the first leg pulls up from below the screen and the foot comes into view. That turns the open line into a finished arch.

Each stage gets scroll in proportion to its drawn length, so the line seems to grow at a steady speed. This makes the same code suit every screen:

| Screen | Slide into place | First leg | Arc | Second leg |
|---|---|---|---|---|
| 1440 × 900 | 8% | 5% | 82% | 5% |
| 375 × 812 | 2% | 36% | 25% | 36% |

The percentages are calculated from the code's formulas (inferred).

**Values (read in code):** a 200vh block, an inner stage 80vh tall and at most 80vw wide, scroll progress multiplied by 0.85, then a quadratic ease in and out. Because of the 0.85, the arch finishes just after the block starts to scroll away (inferred). On load the logo rises 256px over 0.6 seconds after a 1 second delay. A cover screen fades over 0.2 seconds, also after 1 second.

**Unclear:** nothing important. The drawings are SVG paths in the code and were not examined.

### How does the doorway become the next section?

**What the visitor sees:** a small arch rises and grows until its color is the whole screen.

**How it works (read in code).** The door is one 100 × 100px box with rounded top corners and a background color. Its block is 220vh tall, with a full-screen stage that stays fixed. Scroll progress through the block sets two things: the box's scale, which grows with the cube of progress, and its vertical offset, which shrinks to nothing. The cube keeps it small for a long time, then makes it rush. The next section has the same background color, so the visitor never sees a join.

**Values (read in code, door widths calculated for 1440 × 900):**

| Progress | Door width | Distance below center |
|---|---|---|
| 20% | about 190px | about 220px |
| 50% | about 590px | about 28px |
| 80% | about 1,540px, wider than the screen | 0 |

At 80% the menu icon changes color. Moving between pages uses the same arch on a canvas: 1 second to cover, a 0.25 second wait, then 1.4 seconds to open.

### What moves the words?

**How it works (read in code).** The paragraph is split into words. Each gets a random destination up to 200px sideways and 150 to 450px up or down, with a random tilt up to 40 degrees. This is a GSAP timeline that is never played. Scroll sets its position directly. Its curve starts fast, so words scatter early. The code also sets a 3 second catch-up on the scroll trigger, but that applies to an empty animation and does not smooth the words (inferred from the GSAP code).

Matter.js runs a separate zero-gravity world. Three small characters (a magnet, a cylinder and stairs) float there and react to the cursor. On phones they can be dragged, and that drag blocks page scrolling.

### How Swipe could build its own

- One pill, driven by one progress number from 0 to 1. Position, scale and color all read from it.
- Grow an ordinary element with a transform. Match its color to the next section.
- Hold readable copy still. Limbo's words become unreadable as they scatter.

## Phantom

### How does a drag become movement?

**How it works (read in code).** The canvas listens to separate touch and mouse events. It follows one finger and cancels the browser's own response to every touch, which is why a vertical swipe cannot scroll the page.

- **During a drag**, the pixel distance is converted to the same distance in the 3D scene, so the grid stays under the finger one to one.
- **On press**, the camera pulls back from 3.43 to 3.83 units over 0.4 seconds. It returns over 0.4 seconds when a drag ends. This gives the "picked up" feeling.
- **Speed** is simply the last movement before release. There is no averaging. While the pointer is held still the speed keeps fading, so pausing before release gives little or no throw.
- **Glide:** each frame adds the speed, then reduces it by 4 × the frame's time in seconds.
- **Settle:** the grid stops wherever the glide ends. It does not snap to a tile.

**What the glide works out to at 60 frames per second (inferred):**

| After release | Speed left |
|---|---|
| 0.17s | 50% |
| 0.35s | 24% |
| 0.5s | 13% |
| 0.72s | 5% |
| 1s | under 2% |

The total glide is about 15 times the last frame's movement.

Arrow keys act like a 4px drag, which glides to about 60px in total (inferred). Tab moves the grid to the next project over 0.3 seconds. The grid code has no mouse wheel listener.

### How is a tap told apart from a drag?

**Read in code:** by distance only. Moving more than 3px from the press point makes it a drag for the rest of that press. Releasing below that opens the project under the pointer. Time is not considered. Three pixels is very little for a thumb, so a shaky tap may count as a drag (inferred).

### How does the curve work?

**Read in code.** The tiles are flat squares on a flat grid, 11 columns wide, that repeats endlessly by moving tiles from one side to the other. The whole scene is drawn to an image first. A small graphics program then bends that image like a camera lens, more toward the edges, and darkens the corners.

- Lens strength is −0.07 multiplied by the screen's width-to-height ratio, so wide screens curve more and tall phones much less.
- The curve eases in over 1 second after the intro.
- If the device draws too slowly, the lens is skipped and the grid is flat.

The tile under the pointer brightens toward its own blurred color. This is turned off on phones.

**Unclear:** the project-opening color wash was outside the questions and was not traced.

### How Swipe could build its own

- Keep one-to-one drag, the press response and the short glide.
- Add a snap. Phantom can stop anywhere because its grid is endless. A deck needs a clear result.
- Never cancel vertical touches.
- If a curve is wanted, tilt each card by its distance from the center with CSS. The lens needs the whole page drawn in WebGL.

## Serious Business

### How is the intro sequenced?

**Read in code.** The intro lives in its own 11 KB script with a small animation engine, so it starts before GSAP, Three.js or the main styles arrive. It moves SVG letters and the smiley by changing CSS variables. Times count from when the intro starts:

| Time | What moves | Easing |
|---|---|---|
| 0.25 to 1.25s | Smiley rolls in from the left and goes half a turn past its place | Quadratic, slows at the end |
| 0.35 to 1.23s | The 7 letters of SERIOUS rise, 0.0625s apart, 0.5s each | Slight overshoot (back, 1.70158) |
| 1.25 to 2.0s | Smiley rolls back to its place | Quadratic, slow at both ends |
| 1.33 to 2.26s | The 8 letters of BUSINESS rise from last to first, so they appear as the smiley passes | Slight overshoot |
| 2.26s | Name complete. Waits here if loading is unfinished | |
| Next 0.5s | Words close the gap, the smiley shrinks to 19%, and the logo moves to its place in the page | Quadratic, slow at both ends |
| 0.25s into that move | The hero content is shown and its own animations start | |
| 0.25s after the move ends | Scrolling unlocks | |

The roll looks real because the turn is tied to the distance: one circumference is one full rotation.

### What does it wait for?

**Read in code:**

1. The SVG shapes the intro uses must load before anything moves.
2. Only then does it request the main styles, main script and 3D smiley model.
3. The ending starts when both are true: the letters have finished, and those three files have arrived.
4. The main script then waits until the 3D coin has drawn its first picture, plus 0.05 seconds.

So a fast visitor still waits at least 2.26 seconds, and a slow one sees the finished name sit still. The real page is hidden throughout. The intro was not found to have a skip control.

The raised coin is the only Three.js part traced. The pointer moves a light around a still model, with a soft follow of 0.05 per frame. On tablets and phones it is drawn as a still.

**Unclear:** none of the planned questions. The source maps point to a private network address, so they were not requested.

### How Swipe could build its own

- Tie the thumb's turn to the distance it rolls.
- Ship the opening in a small script that needs no library.
- Put the headline on screen from the first paint and play the roll around it. Keep scrolling available.

## Non-Linear Studio

### What turns the squiggle?

**Read in code:**

- **On load:** it grows from nothing to full size in 1.4 seconds, while already turning.
- **Idle:** it turns 0.008 radians every frame. That is one full turn in about 13 seconds at 60 frames per second, or half that on a 120Hz screen (inferred).
- **Drag:** the width of the window equals one full turn, or 1.8 turns by touch. It follows with a soft lag of 0.28 per frame. Releasing keeps it turning, losing 4% of its speed each frame.
- **Past 45 degrees:** it spins two full turns in 1.2 seconds while the background, text color and material change together. There are seven looks, including glass, grass and leather. A thin line fills to show how close the drag is to the change.
- **Scroll and hover:** nothing in this code connects them to the rotation.

**Observed:** it turned with no input, and one sideways drag changed the grey scene to a glass one.

### How does it pass in front of some letters and behind others?

**Read in code.** The word "Linear" that visitors see is drawn inside the 3D scene by a text tool for Three.js (troika). It records depth like a solid object. When the squiggle is drawn, the graphics card compares depth at each pixel and hides whichever is farther away. The normal HTML word remains for size and position but is clipped from view. "Non" and "Studio" are ordinary HTML.

**Unclear:** the exact depth of the squiggle. It depends on the 3D model file, which was outside the approved file types.

### How does the sideways row work?

**Read in code.** On computers the section's height is set to half a screen per project. The row stays fixed while the section scrolls, and scroll progress sets how far left it slides. A progress bar runs from 15% to 100%. If the site's custom smooth scroll is off, the row follows with a soft lag of 0.1 per frame.

On phones and tablets there is no pinning. The same row becomes a swipe slider.

### The slider, which matters most for Swipe's deck

**Read in code.** One reusable slider serves the small-screen versions of the project row and the testimonials.

| Behavior | Value |
|---|---|
| Movement before deciding direction | 6px |
| Vertical gesture | The slider lets go, and the page scrolls |
| Browser setting | Vertical panning stays with the browser (`touch-action: pan-y`) |
| Touch during drag | Follows the finger exactly |
| Counts as a flick | Faster than 300px per second |
| Where a touch flick lands | 0.3 seconds ahead at release speed, rounded to the nearest slide |
| Where a mouse flick lands | One slide onward |
| Settle time after touch | 0.3s plus distance ÷ 1500, at most 0.9s, slowing at the end (`power3.out`) |
| Keyboard | Left, Right, Home and End when the slider has focus |
| Screen readers | Labeled as a carousel, with each slide numbered |
| Reduced motion | Jumps to place |

It has no sideways-wheel handling, so a trackpad swipe does not move it. The site's Archive page does handle that, as described under [inner pages](#inner-pages). No handling of the phone's edge back-swipe was found either.

### How Swipe could build its own

- Use the direction rule above for the deck. It is a common pattern and short to write.
- Choose drag or idle turning for the opening card, not both. JC liked the spin, and a still card waiting for a touch suits Swipe's gesture better (inferred).
- Show progress toward the unlock, as the thin line does here.

## Dgrees Studio

Opened once in the normal browser pane, with no scripts run. The page loaded without a block.

**How does the drawing hold its place and change?** Partly unclear. Observed:

- Five pixel drawings load as separate SVG image files, and there are five approach points. The first file matched the first point.
- In the live review's desktop view, the drawing stays centered while text moves, and it changes in horizontal slices.
- In a narrower window, nothing is held. Each point becomes a slide with its drawing between heading and text, and five dots show the position.

Whether the hold uses CSS `sticky` or a GSAP pin, and how the slices are cut, stayed unclear. The browser tool shows only the first 10 KB or so of each file, and this section's code comes later. Reading further would need a script in the page or another request, which the plan rules out. Resizing the window after loading also made the desktop section disappear, and a reload would have broken the one-visit rule.

**What do the reduced-motion rules do?** Unclear, for the same reason. The live review found that rules exist. None were in the visible part of the files.

**Read in the visible part of the files, with no saved copy:** an animation library with one registered plugin, in the form GSAP uses, plus Lenis scroll styles and named easing curves. Because no file was saved, these are labeled Observed, not Read in code.

**How Swipe could build its own:** hold the card with CSS `position: sticky` and change its face as each step arrives. On phones, stack the steps or use the deck.

## Home page code maps

Read in code unless marked. Each item covers the home page only.

### Limbo map

- **Sections:** logo block, statement, first door, scattering words, second door, client work, closing steps.
- **Look:** three colors, cream `#f3ecdb`, sand `#d7c19f` and near-black `#141414`. One typeface, Moderat, in four weights. The main statement is 220px with a very tight line height of 0.79, and 100px on small screens. Section headings are 150px and 60px. A 12-column grid has 24px gaps, or 12px below 960px. The main breakpoints are 960px and 768px.
- **Motion beyond the questions:**

| What | Trigger | Change | Time |
|---|---|---|---|
| Statement words | Scrolls into view | Rise from below with a 10 degree tilt, 0.2s apart | 0.8s, `power2.out` |
| Client images | Scroll position | Drift upward at three different speeds | Follows scroll |
| Menu opening | Click | The arch shape reveals the menu, then links rise 0.09s apart | 0.8s, `expo.out` |
| Menu closing | Click | Links leave first, then the arch returns | 0.8s, `expo.in` |
| Cursor | Pointer moves or hovers a link | A hand-drawn cursor with snap and burst frames | Frame by frame |

- **Scroll:** native browser scrolling, with no smoothing.
- **Input:** pointer and touch for the floating characters, and the wheel for the steps. No key handling was found.
- **3D and canvas:** no 3D. A flat canvas draws the arch for the menu and page changes.
- **Loading:** a plain cover for 1 second, then a 0.2 second fade. The header logo hides after 300px of scrolling.
- **Phone:** smaller type and gaps, characters can be dragged, and the steps follow page scroll. **Reduced motion:** none found.

### Phantom map

- **Sections:** the home page is one full-screen Work view, with a grid and a list version. There are no stacked sections.
- **Look:** black and white, with small accents such as orange `#ff6b00`. Each project brings its own color. Helvetica Now for reading and Ballinger Mono for labels. Type scales with the screen between set limits. Breakpoints are 1024px, 1440px and 1920px.
- **Motion beyond the questions:**

| What | Trigger | Change | Time |
|---|---|---|---|
| Intro | Files ready | A figure made of particles plays, then the grid comes forward | Grid takes over 3.2s after it starts |
| Grid drift | Pointer moves | The grid leans slightly toward the pointer | Continuous |
| Grid fade | Another view opens | Dims to 30% and moves back | 1s |
| Page color | Page change | Main and second colors blend | 1s |
| List rows | List opens | Fade in, 0.05s apart | 0.5s |

- **Scroll:** none on the grid. Other pages use Lenis at 0.7 seconds per scroll step, with a fast start and slow end.
- **Input:** touch, mouse and keys, as described above. The page also has optional sound. Holding the grid slows the music, and fast scrolling on other pages speeds it up by as much as 30%.
- **3D and canvas:** one canvas. The grid is flat tiles with video textures, followed by the lens, with a wide 85 degree camera view.
- **Loading:** grid images and a 3D figure load first. Sounds load too.
- **Phone:** no pointer highlight. **Reduced motion:** not checked by the grid.

### Serious Business map

- **Sections:** hero with a small video, facts and about, services, selected work, trending articles, clients and awards, contact banner, footer. Contact and cookie panels sit above.
- **Look:** pink `#ff7ec4` and light pink `#fbc1d4` with near-black `#1e1e1e`. Violet `#c3abff` and yellow `#fed35b` mark other areas. PP Mori for most text, with Nib Pro as a second face. All sizes scale with the window. Breakpoints are 600px and 1025px.
- **Motion beyond the questions:**

| What | Trigger | Change | Time |
|---|---|---|---|
| Headings | Scroll into view | Lines rise and tip upright from a 35 degree lean | 0.75s, `Quart.easeOut` |
| Text | Scroll into view | Lines, words or letters slide up from a hidden edge | 0.75s |
| Hero video | Scroll position | Grows from about 17% width to full width | Follows scroll |
| Service cards | Scroll position, computers only | The section holds while cards stack over each other | Follows scroll |
| Background color | Section reaches mid-screen | Dark and pink themes swap | 0.5s, `Quad.easeInOut` |
| Buttons | Hover | The circle swaps sides and the arrow slides through | 0.35 to 0.5s |
| Header logo | Hero leaves the screen | Flips into place with a small overshoot | 0.5s, `Back.easeOut` |
| Footer name | Footer appears | The smiley jumps up, lands, squashes to 80% and springs back. Its eyes follow the pointer | About 2.2s |
| Page change | Link | Stacked color panels rise, carrying the logo | About 1s each way |

- **Scroll:** Lenis smoothing on computers. Tablets and phones use native scrolling.
- **Input:** hover, click, carousel dragging through the Swiper library, and a custom cursor on computers.
- **3D and canvas:** one small scene with a still smiley, one ambient light and one moving point light with soft shadows.
- **Phone:** no pinned services, no moving coin light. **Reduced motion:** none found.

### Non-Linear map

- **Sections:** hero, video, text block, moving client strip, featured projects, recognitions, industries, testimonials, footer.
- **Look:** pale grey `#e2e2e2`, black and mid-grey, with violet `#6d58ff` as a rare accent. One custom typeface, NonSans, with PP Editorial New for contrast. All sizes scale from a 1440px design on computers and 390px on phones. The main breakpoint is 750px.
- **Motion beyond the questions:**

| What | Trigger | Change | Time |
|---|---|---|---|
| Text reveal | Scroll into view | Each word or letter flips to a symbol and back, one after another | 0.4s each, 0.045 to 0.1s apart |
| Hero labels | Load | Scale from nothing, 0.08s apart | 1.2s, `power3.inOut` |
| Video | Scroll position | Window widens while the video settles from 115% to 100% | Follows scroll |
| Client strip | Always | Slides sideways at a steady 180px per second, or 100px on phones and tablets | Endless |
| Page change | Link | The old page shrinks to 95% and lifts while the new one wipes up over it | 0.8s, `power2.inOut`, overlapping |

- **Scroll:** its own engine on computers. It catches up by 9% per frame and adjusts for screen speed. Phones use native scrolling.
- **Input:** pointer, touch and keys, including the slider described above. The page is held still and moved by code, so keyboard scrolling has to be rebuilt by hand.
- **3D and canvas:** one hero scene with a perspective camera. Scene changes spread across the screen in a 50-cell grid pattern.
- **Phone:** sliders replace the pinned row. **Reduced motion:** slider and cookie window only.

### Dgrees map

Observed, from the page and the visible part of its files:

- **Sections:** opening video, introduction, works, approach, orange statement, judgment, expertise, insights and contact.
- **Look:** off-white `#f7f7f7`, ink `#1b1f27` and orange `#ff5900`. Pastiche Grotesque for headlines and reading, Moderat Mono for labels, PP Editorial Old as a serif. A faint noise texture covers the background.
- **Motion:** introduction words darken one by one with scroll. The settings list a 2 second loader and 0.4 second page changes.
- **Scroll:** Lenis smoothing.
- **Phone:** approach steps become a swipeable set with dots.
- **Input, canvas and reduced-motion details:** unclear, for the reason given above.

## Inner pages

Read in code. Only what the home pages do not already show.

### A pill track with a thumb

**Where:** Phantom's contact form, where a three-step slider sets how long the form is.

**How it works:** below 1024px, the track is 36px tall with fully rounded ends, and the thumb is a 32px circle with 2px of space around it. On wider screens the same control becomes a thin marked line with a 12px dot. Pressing anywhere on the track jumps the thumb there. While dragging, the thumb follows the pointer exactly with no transition. On release it moves to the nearest step in 0.6 seconds. The thumb grows to 110% on hover in 0.1 seconds, and the cursor changes from an open hand to a closed one.

**Keyboard and screen readers:** it is announced as a slider with its range and a text label for each step. Arrow keys, Home and End move it. The collected code does not make the thumb reachable with Tab, so the keys may not work in practice (inferred).

**What it means for Swipe:** this is the whole structure of the opening control. Differences for Swipe:

- Start only from the thumb. Jumping to the pressed point would unlock the page by accident.
- Let vertical movement scroll the page. Phantom blocks all touch scrolling on its track.
- Use a button for keyboard and screen readers. A slider role suits picking a value, and Swipe's control does one action.
- Return in about 0.3 seconds. Phantom's 0.6 is relaxed because it is a form setting.

### A stack of cards driven by scroll

**Where:** Non-Linear's Services page.

**How it works:** the section stays fixed while the visitor scrolls. Scroll progress is divided equally between the cards, and each card slides up by its full height during its share. There is no snapping, so cards can stop halfway.

### Limbo's other pages

Pages collected: About, Citi, Join us, Services, Works, one project and one job.

- **Same frame everywhere:** a thin frame, a cream header and the arch page change. The frame and header colors switch as the visitor scrolls past the introduction.
- **Characters:** the small floating characters also appear on About, Works and job pages, mostly at random places.
- **Works:** projects repeat in groups of three, two squares at different heights and then one wide image.
- **Projects:** each project supplies its own background and text color, so the header, frame and menu change with it.
- **Related projects:** the arrows move the row sideways by one screen and up at the same time, like climbing stairs. It takes 1.4 seconds, slow at both ends.
- **Services:** panels open and close over 0.9 seconds with a fast start.
- **Lottie:** no collected page calls it.

### Phantom's other pages

Pages collected: About (Agency and Approach), Careers, one job, Contact, Privacy, and one project.

- **Project page:** the title fades in while its first line drops and its last line rises by 40px, over 0.8 seconds. The main image can drift from −70px to 70px as the page scrolls.
- **Text reveal:** letters, words or lines appear one after another. Letters take 1 second each with 0.01 seconds between them, and lines take 2 seconds with 0.07.
- **Moving image strip:** it slides by itself, speeds up when the visitor scrolls faster, and changes direction with the scroll.
- **Team faces:** portraits built from particles in 3D. One face turns into the next over 1.6 seconds.
- **Small touches:** a round cursor label grows in over 0.4 seconds and dips to 80% when clicked. The About switch slides a highlight between two options.

### Serious Business's other pages

Pages collected: About, Service, one service detail, Work, one project, Blog, one article, Press, Imprint and Privacy.

- **About:** photos appear under the pointer as it moves, at most one every 0.2 seconds, and leave after 3.5 seconds. A smiley drops in, squashes and settles.
- **Team and work lists:** pointing at a name opens a small video window in 0.4 seconds. It glides between names, covering 10 to 15% of the remaining distance each frame.
- **Service:** repeats the stacking service cards, with testimonials and awards.
- **Blog:** choosing a category slides the old list away and loads the new one without a full page change, in about 0.6 seconds.
- **Legal and press pages:** plain text with the shared header and footer.

### Non-Linear's other pages

Pages collected: Studio, Services, Work, one project, Archive, Contact, Privacy and one industry.

- **Archive:** an endless grid to drag in any direction, close in idea to Phantom's. It drifts slowly by itself, 6px across and 3px down each second. Its glide slows according to elapsed time, so it feels the same on any screen. Less than 5px of movement counts as a click, which enlarges the image. Arrow keys then step through images and Escape closes.
- **Work opening, computers:** project images appear one by one in a pile, then spread into a list over about 0.8 seconds. Unselected images stay blocky and pixelated until chosen.
- **Work opening, phones:** a swipeable row that loses 5% of its speed per frame, then snaps to the nearest project.
- **Work list:** the preview image follows the pointer, by up to 120px sideways and 8px up or down.
- **Services opening:** tabs that move on by themselves every 6 seconds, with a line showing the time left.
- **Project gallery:** images fly from a grid into a sideways slider in about 2.8 seconds and back in 2. Page scrolling is locked while they move, which is a long time to lose control.

## Feel handoff for Astra

Written for choosing Swipe's direction. No code needed.

### What creates each site's feel

| Site | Feeling | Type | Color | Pace | What does the work |
|---|---|---|---|---|---|
| Limbo | Calm, confident, slightly odd | One family, enormous, lines almost touching | Three flat colors | The visitor sets it | One shape becomes logo, door, menu and page change |
| Phantom | Immersive, precise, physical | Plain sans with small mono labels | Black, with color from the work | Instant response, about 0.7s of glide | The grid stays under the finger, and the camera eases back on touch |
| Serious Business | Cheerful, bouncy, polished | Clean sans with a contrasting second face | Pinks with bright blocks | Quick, 0.35 to 0.75s, with small overshoots | A character that rolls, lands and squashes |
| Non-Linear | Curious, technical, restrained | One custom family, words turned sideways | Grey, until a drag changes everything | Slow idle turn, sudden 1.2s change | One solid object on a flat page |
| Dgrees | Orderly, editorial | Large headlines, tiny mono labels | Off-white and ink, with orange screens | Steady, one idea per screen | The same section pattern repeated |

### How speed creates character

| Feeling | Range seen | Where |
|---|---|---|
| Direct | No delay while dragging | Phantom, Non-Linear on touch |
| Quick reply | 0.25 to 0.4s, fast start | Phantom's press, Serious Business buttons |
| Confident reveal | 0.75 to 0.8s, fast start and soft stop | Limbo's words, Serious Business headings |
| Scene change | 0.8 to 1.4s, slow at both ends | Limbo's page wipe, Non-Linear's material change |
| Playful | A small overshoot, then rest | Serious Business letters and footer |

Replies to a touch or click are short. The longest movements are mostly full-screen changes and loading scenes.

### What to borrow for Swipe

1. **One shape with several jobs** (Limbo). The pill track can be the control, the transition, the menu icon and the closing contact shape.
2. **Direct touch** (Phantom). The thumb never lags behind the finger. All softness comes after release.
3. **A little bounce in one place only** (Serious Business). Give overshoot to the thumb and keep everything else calm. Bounce everywhere would make Swipe feel like a toy.
4. **A visible consequence** (Non-Linear). Passing the threshold changes color and mood at once, so the swipe feels like it did something.
5. **A steady rhythm after the opening** (Dgrees). One idea per screen lets the opening stay the loudest moment.

### Choices for JC and Astra

- **Two or three colors?** Limbo shows how far three flat colors go. A door-style transition needs neighboring sections to differ clearly in color.
- **How large is the headline?** Limbo's 220px with 0.79 line height is a large part of its presence. Swipe's approved headline, "You already know how this works.", is six words, so test it at full size on a phone.
- **Who sets the pace?** Limbo gives it to the visitor, and Serious Business takes 2.26 seconds first. A short roll-in with the headline already visible sits between them.
- **How bouncy is the release?** Try no overshoot, a small one and a clear one on a phone, side by side.

### What to leave behind

- Text that scatters, because it stops being readable.
- Intros that hide the page.
- Scroll engines that replace the browser's own. Limbo has the strongest feel here and uses native scrolling.
- Ignoring reduced motion.

## What this means for Swipe's prototypes

The starting values below are proposals to tune by hand. Those marked * come from a reference.

### 1. The track becomes the page

**Simplest build:** an HTML button on a pill-shaped track, the browser's Pointer Events, and one progress number that sets the thumb position, the fill and the growth. Use CSS transforms for the movement.

**Libraries:** none needed. Motion or GSAP would help only if the release spring proves hard to tune.

| Setting | Start with |
|---|---|
| Movement before it counts as a drag | 6px* |
| Vertical movement on the thumb | Scrolls the page (`touch-action: pan-y`)* |
| Unlocks at | 65% of the track, or a flick faster than 300px per second* |
| Returns to start if released early | 0.3s |
| Press response | Grow the thumb to 110% over 0.1 to 0.15s* |
| Track and thumb size | Phantom uses a 36px track and 32px thumb*. Go larger for a main action, about 56 to 64px tall |
| Growth to full screen | 0.4 to 0.5s*, slow then fast, as Limbo's door does |
| Thumb rolling in | About 1s*, with the headline already visible |

**For growth,** scale a separate circle from the thumb's position. Stretching the pill itself would distort its rounded ends.

**Main risk:** visitors may not realize they can swipe, or may think they must. The page has to scroll normally without unlocking, and the button has to work with a click and the keyboard.

### 2. The deck

**Simplest build:** absolutely positioned HTML cards, Pointer Events, and the direction rule from Non-Linear's slider.

**Libraries:** none needed for three or four cards.

| Setting | Start with |
|---|---|
| Decide direction after | 6px*, then give vertical gestures to the page |
| Tap or drag | Under 6px is a tap. Phantom's 3px is tight for a thumb |
| Flick | Faster than 300px per second* |
| Distance that also counts | 35% of the card's width |
| Settle | 0.3 to 0.5s, slowing at the end* |
| Card tilt while dragging | Up to 8 degrees |

**Trackpads:** Non-Linear's slider ignores trackpad swipes. Its Archive grid accepts them, but takes the wheel over completely, so the page cannot scroll. Start with dragging, buttons and arrow keys only, and test trackpads later.

**A second version to consider:** Non-Linear's Services page holds a stack of cards while ordinary vertical scrolling lifts them away one at a time. It avoids every sideways-gesture problem, but it loses the swipe. It suits a fallback or the held card.

**Main risk:** the phone's edge back-swipe. No reference solves it. Keep cards away from the screen edge and test on real phones.

### 3. The held card

**Simplest build:** a section about one screen tall per step, with the card held by `position: sticky`. Limbo holds its logo and doors this way, and so does Non-Linear's row when its custom scroll is off. An `IntersectionObserver` changes the card's face as each step arrives.

**Libraries:** none needed. GSAP ScrollTrigger helps only if the change must follow the scroll exactly.

**Starting values:** 80 to 100vh per step and a 0.25 to 0.4 second change.

**Main risk:** phone height. A held card plus text can fill a small screen, and the browser's address bar changes the height while scrolling. Use a simple stack if it feels cramped, as Dgrees and Non-Linear both switch layouts on small screens.

### All three

- Build the reduced-motion version first: the same content with a short fade and no growth, roll or glide.
- Base glides on elapsed time. Non-Linear's idle turn adds a fixed step per frame, so it runs faster on faster screens.
- Animate only transforms and opacity where possible.

## Three.js: evidence for the decision

The choice stays with JC and Astra.

**Evidence for using it**

- A solid object that weaves through letters from any angle, as Non-Linear does, needs real depth.
- Phantom's lens across a whole moving scene also needs WebGL.
- Realistic materials and moving light come with it.

**Evidence against needing it**

- Limbo, the lead for overall feel, shows no 3D library in its home page code.
- All three prototypes can be built with HTML, CSS and Pointer Events.
- It adds weight. The two Phantom files that appear to hold most of Three.js are about 181 KB of its 553 KB (inferred from their contents).
- Text drawn in a 3D scene needs an HTML copy for screen readers and search.
- Phantom needs a flat fallback for slow devices, and Serious Business stops live rendering on tablets and phones.

**A middle path:** a card weaving through the headline can be tried with two layers of HTML text, one behind the card and one in front with some letters hidden. Choose Three.js if the design calls for an object that turns in real depth.

## Evidence index

Search for the term in the named file, inside `/Users/jc/swipe-reference-code/<site>/files/`. File names are shortened to their endings.

| Site | Finding | File ends with | Search term |
|---|---|---|---|
| limbo | Logo component | `d34b7c6.js` | `name:"IntroLogo"` |
| limbo | Logo arc rotation | `d34b7c6.js` | `arcPercentage-180` |
| limbo | Progress multiplied by 0.85 | `d34b7c6.js` | `.85*` |
| limbo | Logo block height | `d34b7c6.js` | `height:200vh` |
| limbo | Logo entrance | `d34b7c6.js` | `600ms cubic-bezier` |
| limbo | Cover screen | `71374de.js` | `name:"LoadingScreen"` |
| limbo | Door component | `5d3d851.js` | `name:"Door"` |
| limbo | Door block height | `5d3d851.js` | `height: 220vh` |
| limbo | Door offset | `5d3d851.js` | `1024*Math.pow` |
| limbo | Door shape | `5d3d851.js` | `50px 50px 0 0` |
| limbo | Page change wipe | `5d3d851.js` | `phase2:1` |
| limbo | Scattering words | `5d3d851.js` | `explodingTween` |
| limbo | Word travel | `5d3d851.js` | `300*Math.random()+150` |
| limbo | Catch-up setting | `5d3d851.js` | `scrub:3` |
| limbo | Floating characters | `71374de.js` | `name:"CharacterController"` |
| limbo | Zero gravity | `71374de.js` | `gravity:{scale:0}` |
| limbo | Closing steps | `71374de.js` | `name:"FooterStaris"` |
| limbo | GSAP version | `755b837.js` | `3.14.2` |
| limbo | Matter.js version | `755b837.js` | `0.18.0` |
| phantom | Drag threshold | `page-d2c3b28f523f7a3e.js` | `this._isDrag=!0` |
| phantom | Speed and glide | `page-d2c3b28f523f7a3e.js` | `velocity.lerp(` |
| phantom | Camera distance | `page-d2c3b28f523f7a3e.js` | `3.43` |
| phantom | Press easing | `4227-311450b3d43ea27f.js` | `.23,1,.32,1` |
| phantom | Touch handling | `page-d2c3b28f523f7a3e.js` | `"touchstart"` |
| phantom | Arrow keys | `page-d2c3b28f523f7a3e.js` | `"ArrowLeft"` |
| phantom | Tab between projects | `page-d2c3b28f523f7a3e.js` | `onFocusChange` |
| phantom | Lens formula | `page-d2c3b28f523f7a3e.js` | `0.88 + distortion` |
| phantom | Lens strength | `page-d2c3b28f523f7a3e.js` | `distortionFactor` |
| phantom | Endless grid | `page-d2c3b28f523f7a3e.js` | `updateGridTiling` |
| phantom | Flat fallback | `page-d2c3b28f523f7a3e.js` | `setGraphicsTier` |
| phantom | Lenis version | `5792-1b3e1d46111960e5.js` | `lenisVersion="1.3.17"` |
| phantom | Reduced-motion default | `3478-3e5f58c6dbbb2728.js` | `reducedMotion:"never"` |
| serious-business | SERIOUS letters | `preloader.js.aa8fa1.js` | `seriousLetters` |
| serious-business | BUSINESS letters | `preloader.js.aa8fa1.js` | `businessLetters` |
| serious-business | Overshoot | `preloader.js.aa8fa1.js` | `1.70158` |
| serious-business | Smiley shrink | `preloader.js.aa8fa1.js` | `35.72/187.14` |
| serious-business | What it waits for | `preloader.js.aa8fa1.js` | `loaderComplete` |
| serious-business | Files requested during intro | `preloader.js.aa8fa1.js` | `smile.glb` |
| serious-business | Hand-off to page | `js__main.js` | `finishIntro` |
| serious-business | Coin light follow | `js__main.js` | `lerp:.05,bounce:.65` |
| serious-business | Three.js version | `js__main.js` | `window.__THREE__="164"` |
| serious-business | Lenis version | `js__main.js` | `lenisVersion="1.1.9"` |
| serious-business | Lottie version | `js__main.js` | `5.12.2` |
| non-linear | Idle turn | `7024qxWP.js` | `_autoRotateSpeed=.008` |
| non-linear | Scene change angle | `7024qxWP.js` | `_dragThreshold=Math.PI/4` |
| non-linear | Drag lag | `7024qxWP.js` | `_dragLerp=.28` |
| non-linear | Word in the 3D scene | `7024qxWP.js` | `text:"Linear"` |
| non-linear | Word records depth | `7024qxWP.js` | `material.depthWrite=!0` |
| non-linear | Pinned row | `7024qxWP.js` | `featured-projects__sticky` |
| non-linear | Direction rule | `7024qxWP.js` | `axisThreshold` |
| non-linear | Vertical panning | `7024qxWP.js` | `touchAction="pan-y"` |
| non-linear | Flick and landing | `7024qxWP.js` | `_snapWithVelocity` |
| non-linear | Reduced motion in slider | `7024qxWP.js` | `prefers-reduced-motion: reduce` |
| non-linear | GSAP version | `7024qxWP.js` | `3.15.0` |
| non-linear | Three.js version | `7024qxWP.js` | `"178"` |
| non-linear | Astro version | `non-linear.studio__index.html` | `Astro v5.12.0` |
| limbo | Statement words | `5d3d851.js` | `stagger:.2,yPercent:100` |
| limbo | Menu | `71374de.js` | `stagger:.09` |
| limbo | Cursor | `71374de.js` | `name:"CustomCursor"` |
| limbo | Headline size | `5d3d851.js` | `line-height:.79` |
| phantom | Intro hand-off | `page-d2c3b28f523f7a3e.js` | `3200)` |
| phantom | Grid drift | `page-d2c3b28f523f7a3e.js` | `multiplyScalar(.07)` |
| phantom | Camera view | `page-d2c3b28f523f7a3e.js` | `fov:85` |
| phantom | Scroll settings | `layout-8d3a641fecc0c24d.js` | `duration:.7,easing:` |
| phantom | Sound reacting | `layout-8d3a641fecc0c24d.js` | `playbackRate` |
| serious-business | Heading reveal | `js__main.js` | `-35deg` |
| serious-business | Hero video growth | `js__main.js` | `16.86` |
| serious-business | Theme swap | `js__main.js` | `"dark-pink"` |
| serious-business | Page change | `js__main.js` | `timeScale(1.5)` |
| serious-business | Footer name | `js__main.js` | `32.822deg` |
| non-linear | Text reveal | `7024qxWP.js` | `is-sym` |
| non-linear | Client strip speed | `7024qxWP.js` | `isDesktop?180:100` |
| non-linear | Scroll engine | `7024qxWP.js` | `ease:.09` |
| non-linear | Page change | `7024qxWP.js` | `inset(100% 0% 0% 0%)` |
| non-linear | Scene change pattern | `7024qxWP.js` | `uGridSize:{value:50}` |
| phantom | Pill track slider | `5280-1d8f2f80e7155a23.js` | `transform 600ms ease` |
| phantom | Slider for screen readers | `5280-1d8f2f80e7155a23.js` | `role:"slider"` |
| phantom | Track and thumb size | `d61b97f9fc9f4d15.css` | `height:36px;margin:0 auto` |
| phantom | Project title | `page-65303c742e9f7416.js` | `40*t}px` |
| phantom | Image drift | `page-65303c742e9f7416.js` | `[-70,70]` |
| phantom | Scroll-driven strip | `8724.d06c42f2189a82bf.js` | `damping:100,stiffness:600` |
| phantom | Team faces | `105-bc87d0664ce354ff.js` | `duration:1.6` |
| limbo | Related projects | `3e41ded.js` | `duration:1.4,ease:"expo.inOut"` |
| limbo | Service panels | `09e130e.js` | `duration:.9,ease:"expo.out"` |
| limbo | Works pattern | `34474c8.js` | `push-down` |
| serious-business | Photos under pointer | `js__main.js` | `3500` |
| serious-business | Blog loading | `js__main.js` | `only-content` |
| non-linear | Scroll-driven stack | `7024qxWP.js` | `slides__content` |
| non-linear | Archive drift | `7024qxWP.js` | `driftX=6` |
| non-linear | Archive glide | `7024qxWP.js` | `Math.exp(-5*` |
| non-linear | Work row on phones | `7024qxWP.js` | `_snapToNearest` |
| non-linear | Pixelated images | `7024qxWP.js` | `is-pixelated` |

Phantom's Three.js version and Limbo's Lottie version come from the loaded page and are recorded in their manifests.
