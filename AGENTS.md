# Swipe main website

Company website for Swipe Inc. Two agents share this repo: Codex and Claude Code. `docs/` is their shared memory; chat history is not shared, so anything the other agent needs goes in a file.

## Start of every session

1. Read `docs/handoff/PLAN.md`: current roles and tasks.
2. Run `tail -n 15 docs/handoff/PROGRESS.md`: what happened last.
3. Load the always-on skills in `docs/handoff/SKILLS.md`, then the ones its table gives for your task.
4. Open only the brain file your task needs.

| File | Holds | Who writes it |
|---|---|---|
| `docs/brain/company.md` | Facts the site may state | Planner |
| `docs/brain/website-content.md` | Sections and copy | Planner |
| `docs/brain/creative-direction.md` | Look, feel, motion, references | Planner |
| `docs/brain/decisions.md` | Decisions and open questions | Either; add rows |
| `docs/handoff/PLAN.md` | Roles and the task list | Planner |
| `docs/handoff/PROGRESS.md` | Append-only log | Either; append |
| `docs/handoff/SKILLS.md` | Which skill, when, how to load it | Either |
| `docs/handoff/WORKFLOW.md` | Handoffs, parallel work, subagents. Read before claiming a task, building, or dispatching a subagent | Either |
| `docs/handoff/plans/` | Detailed build plans | Planner |

## End of every session

Record JC's new decisions in `decisions.md`, then append a log line to `PROGRESS.md`. The session is finished when the other agent could continue from the files alone.

## Rules

- JC's latest message wins, then this file, then the brain, then a skill's defaults.
- The brain is the source of truth. When code and brain disagree, log it and ask the planner; change the brain before the code.
- State only facts from `company.md`. Mark missing ones `TBD` and add a question to `decisions.md`.
- This GitHub repo is public. Keep phone numbers, finances, user data, partner details and secrets out of every file.
- Ask JC about direction, brand and anything irreversible. Decide reversible details yourself and log them as `Proposed`.
- Commit on task branches. Pushing, merging to `main`, deploying and buying need JC's yes.
