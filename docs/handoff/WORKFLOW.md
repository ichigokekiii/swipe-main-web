# Workflow

## Take a task

1. Pick a task for your role from `PLAN.md` whose "After" tasks are done.
2. Check the log. If the task's newest line is `claimed` by the other agent, pick another.
3. Append a `claimed` line. Read the log again right before your first edit, and re-read each file before changing it: the other agent may have edited it since your session started.
4. Work only in the files listed for that task.
5. Append `done`, `blocked` or `handoff`. Name the files, the branch if any, and the next step.

## Build in phases

Before writing or running a build plan, read [plans/build-method.md](plans/build-method.md): foundation first, then one part of the site per phase.

## Work at the same time

- **Planner in `docs/`, engineer in code:** share the checkout. The files do not overlap.
- **Both writing code:** each takes a task with different files and its own git worktree and branch. Append the `claimed` line in the main checkout before creating the worktree, and the `done` line there afterward.
- Append to the log with `>>` so neither agent overwrites the other.
- Need a file the other agent owns? Append a `note` asking for the change.

## Subagents

Both tools define one subagent, `swipe-worker`. It implements and it reviews, in separate fresh runs.

| Tool | Model | Effort | Defined in |
|---|---|---|---|
| Claude Code | Sonnet 5.5 | medium | `.claude/agents/swipe-worker.md` |
| Codex | GPT-6.2 Sol | medium | `.codex/agents/swipe-worker.toml` |

Follow `subagent-driven-development`, with these overrides:

- Every dispatch is a `swipe-worker`, the final review included, whatever model the skill suggests.
- For a stronger final check, log a `handoff` so the other tool's main model reviews the branch.
- Give a worker its brief, its files and its constraints. Codex spawns it with `fork_turns: "none"`.
- The main agent owns `docs/`, the log and every conversation with JC. Workers report to the main agent.

## Definition of done

The main flow was run for real in a browser, its tests pass, and the log line says what was run. For anything that swipes, that means touch, mouse, keyboard and reduced motion.
