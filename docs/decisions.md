# Decisions

## Adopted
- Cheap model as default and for `explore`; strongest model only for research/planning; small independent model for verification and compaction.
- Short routing descriptions, detailed bodies, long procedures as on-demand skills.
- Read-only subagents with no shell and no nested subagents.
- Research and plan saved as files, then implementation in a clean session.
- Background compaction off, to avoid paying for summaries that may never be used.

## Rejected
- Agent teams and many-agent harnesses: documented token multipliers are the opposite of the goal.
- Price-based subagent routers: they depend on a public pricing catalog and do not route custom providers well.
- Heavy workflow frameworks: extra always-loaded instructions for the same routing that native per-agent models give.

## Corrected along the way
- **Research was first defined as "what, not how", 500 words.** For work on an unfamiliar API this produced a plan with no verified facts, so the cheap implementer researched while coding (slow, trial and error). It was redefined to produce verified facts, a file plan, small steps and acceptance criteria with commands.
- An early recommendation to verify only risky changes had no support in the cited sources. A fact-check by the verifier caught it. Verification stays a gate, with deterministic tests first.
- "Drop the compaction model so the summary reuses the session cache" is plausible but undocumented across providers. Not adopted without measurement.
- A claim that a tool-output cap clears old results was wrong: it caps each result.
- The "2-4 parallel subagents" figure from Anthropic is for research subagents making 10-15 calls each, not a rule for code search.

## Unproven
- Whether a detailed plan makes a cheap model measurably better.
- Real token savings versus a single strong model; no benchmark was run.
- End-to-end behaviour of the restricted write permission on `research`.

## Caveats
- Custom OpenAI-compatible providers need explicit `limit.context/input/output`; otherwise defaults are assumed and compaction timing is wrong.
- Running too many parallel requests can exceed a provider's concurrency limit.
- Text-only models cannot read images; pick a vision-capable model for that.
