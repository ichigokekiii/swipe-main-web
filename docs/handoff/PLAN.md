# Plan

## Current roles

| Role | Agent | Does |
|---|---|---|
| Planner | Codex, GPT-6.3 Astra | Content, creative direction, plans, acceptance |
| Engineer | Claude Code, Opus 5.5 | Architecture, code, tests, fixes |

To swap roles, JC says so and either agent edits this table. Files and tasks follow the role, not the tool.

## Tasks

Status lives in `PROGRESS.md`. A task can start when everything in "After" is done.

| ID | Task | Role | After | Files | Done when |
|---|---|---|---|---|---|
| T1 | Settle content direction with JC, using `grill-me` on the open questions | Planner | | `docs/brain/` | Q1, Q2, Q3 and Q5 are answered in `decisions.md` |
| T2 | Write final copy for every section | Planner | T1 | `docs/brain/website-content.md` | JC approves it and the file's status says so |
| T3 | Set creative direction with JC, using JC's references | Planner | T2 | `docs/brain/creative-direction.md` | Palette, type and motion are chosen and JC approves |
| T4 | Prototype 2 or 3 swipe-to-unlock openings and compare them | Engineer | T3 | `prototypes/` | JC picks one after trying them on a phone and a laptop |
| T5 | Choose the stack and site structure | Engineer | T2, T4 | `docs/handoff/plans/` | Decision is logged with the rejected option and why |
| T6 | Write the build plan | Planner | T5 | `docs/handoff/plans/` | Every section maps to a task with a test |
| T7 | Build the site | Engineer | T6 | Set by the build plan | Every plan task is reviewed and its main flow was run |
| T8 | Accept the site against the brain | Planner | T7 | `docs/handoff/PROGRESS.md` | Each section is checked on a phone and a laptop, with gaps logged |
| T9 | Choose the Swipe domain, set up its main email, and go live | JC, engineer helps with `wizard` | T8, T10 | | The site loads on Swipe's domain, displays its main email, and the address receives mail |
| T10 | Write the Privacy and Terms pages | Planner | T5, Q4 | `docs/brain/privacy.md`, `docs/brain/terms.md` | Both match what the site collects and JC approves them |

Before launch, replace the interim address in the contact section and footer. Confirm After Class's current status and update its call to action if it has changed.

If Apple enrollment becomes urgent, ask JC about shipping a plain version of T2 first.
