# Custom agents

All agents are read-only except `research`, which may write only `PLAN.md` and `research/**`. All deny shell and further subagents.

## Design rules used

- **Description = routing logic.** It is read by the parent on every turn, so keep it short and phrase it as a trigger.
- **Body = behaviour.** Loaded only when the agent runs, so detail goes here.
- **One goal per agent.** No "universal helper".
- **Least privilege.** Reviewers and explorers cannot edit.
- **Stopping conditions.** `steps` limits cost; on the final step tools are removed and the agent must summarise.
- **Fixed output shape.** The parent only sees the final message, so define it.
- **Non-flattering reviewer.** Models default to agreeable; the verifier is told not to praise.
- A non-empty `system` body replaces the provider's base prompt in OpenCode V2, so keep bodies short and put project conventions in an instruction file and long checklists in skills.

## `explore` (cheap model, 6 steps)
Maps where code lives. Returns at most ~1500 tokens as `path:line - what it does`, plus entry points, contracts and tests. Says so and stops when nothing is found.
Use when more than ~3 searches would be needed. Do not use for a 3-line change.

## `research` (strongest model, 20 steps)
Two phases. Phase 1 writes `research/<topic>.md` with verified facts, relevant files and UNKNOWNs. Phase 2 writes `PLAN.md` (max 900 words). Replies with paths and critical UNKNOWNs only. Answers `No research needed` for trivial work.
Invocation: *"@research <raw idea>. Verify the API in the docs; do not guess."*

## `verify` (small independent model, 6 steps)
Compares requirement, diff and test output. Severity thresholds: BLOCKER, MAJOR, MINOR (max 3). Output: `VERDICT: PASS | FAIL`, per-criterion status, findings with `path:line` evidence, and `Not verified`. Drops any finding it cannot prove. It has no shell; the parent passes the evidence. With `steps: 6` it effectively gets 5 tool steps, because the last one is text only.

## `review` skill
The same checklist as `verify`, loaded on demand and costing almost nothing until used.

## Compaction
A small model writes summaries; background summaries are off so unused summaries are not paid for.

## Testing an agent
1. Call it explicitly first (`@name`).
2. Then prompt naturally without naming it; if it is not chosen, sharpen the `description`.
3. Read what the parent receives; if it is long or vague, fix the output section, not the whole prompt.
4. Start with 3-4 agents, keep each file well under 500 lines.
