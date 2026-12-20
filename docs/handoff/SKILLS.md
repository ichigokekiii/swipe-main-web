# Skills

JC has approved every skill here for both agents. Use them without waiting to be asked. Load a skill when its row applies; loading all of them at once would break `principle-guard-the-context-window`.

## How to load

- **Listed in your session:** invoke it by name.
- **Not listed:** run `docs/handoff/skill-path.sh <name>` and read the `SKILL.md` it prints. The pstack skills and `grill-me` need this in both tools.

## Always on

| Skill | Effect here |
|---|---|
| `using-superpowers` | Check for a fitting skill before acting, in every new session |
| `principle-guard-the-context-window` | Read the part you need. Send bulky reading to a subagent |
| `caveman` | Short, plain chat replies, log lines and subagent reports. Use normal prose for site copy, brain files, plans and `how` answers |
| `principle-never-block-on-the-human` | Decide reversible details and keep moving |

## By situation

| When | Load |
|---|---|
| JC sends a rough prompt | `poteto-mode` |
| Exploring ideas | `brainstorming` with `poteto-mode` |
| Stress-testing a direction with JC | `grill-me` |
| Writing a plan | `writing-plans` with `brainstorming` and `poteto-mode`. Save it in `docs/handoff/plans/` |
| JC asks how something works, or wants detail | `how` |
| Shaping the site's structure | `architect` with the design skills |
| Writing core code or data shapes | `principle-foundational-thinking` |
| Running a build plan | `subagent-driven-development`, with the overrides in `WORKFLOW.md` |
| Building a component | `test-driven-development`, then `principle-prove-it-works` before calling it done |
| Something is broken | `systematic-debugging` with the testing skills |
| Adding a feature to an existing design | `principle-redesign-from-first-principles` |
| Any design work | `impeccable` with `principle-exhaust-the-design-space` |
| A step only JC can do, such as DNS or accounts | `wizard` |

## Adding a skill

When JC names a new one, add it to a table above in backticks, then run `docs/handoff/skill-path.sh --check`.
