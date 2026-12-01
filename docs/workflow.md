# Workflow

## Roles

| Role | Model class | Writes | Purpose |
|---|---|---|---|
| Main / implement | cheap | source code | Executes plan steps |
| `research` | strongest | `PLAN.md`, `research/**` only | Verified facts and an executable plan |
| `explore` | cheap | nothing | Maps code to `path:line` |
| `verify` | small, independent | nothing | Verdict against acceptance criteria |
| compaction | small | nothing | Session summaries |

## Step by step

### 1. Describe the idea
Write it raw in the main session. End with: *"Use @research. Verify the API in the docs; do not guess."*

### 2. Research and plan
`research` writes two files and replies with only their paths and the list of critical UNKNOWNs:

- `research/<topic>.md`: VERIFIED FACTS (each with a URL or `path:line`), RELEVANT FILES, UNKNOWN.
- `PLAN.md`: objective, scope, file plan, ordered steps with observable results, spikes, acceptance criteria with exact commands, pitfalls.

### 3. Human review
Read `PLAN.md`. Fixing a mistake here is the cheapest it will ever be.

### 4. Spike (only if needed)
If a critical UNKNOWN remains, run the smallest experiment that resolves it and record the result in the research file. No critical UNKNOWN means skip.

### 5. Implement in a clean session
Clear the session, then:

```text
Implement step 1 of PLAN.md only. Do not research: if a fact is missing, stop and tell me.
Run the checks from the plan and trim output (for example: tail -n 100, grep ERROR | head -50).
```

### 6. Verify
Pass the criteria, the diff and the trimmed test output to `verify`. It has no shell, so the parent supplies evidence.

```text
Use the verify subagent.
Requirement: <criteria from PLAN.md>
Diff: <git diff>
Test output: <trimmed output>
```

Fix BLOCKER and MAJOR findings, then verify again.

### 7. Close
Write state and next step to `NOTES.md`, then clear the session before an unrelated task.

## Delegation rules

1. 1-3 searches: do it inline.
2. More than ~3 searches or more than 5 sequential reads: one `explore`.
3. Two or more genuinely independent work fronts with separate edit surfaces: parallel subagents. Search count alone is not a trigger.
4. Ambiguity or an unfamiliar API: `research`.
5. High-risk change: a verifier different from the author, regardless of model price.
6. When in doubt, work inline. A subagent spends a minute or two reading before it writes.
7. Every subagent task states: objective, output format, allowed tools, stopping condition.

## When to skip the flow
- Resume test: the change is small, risk is contained, and it could be resumed from the request plus `git diff`. File counts never decide. `research` then answers `No research needed`.
- `PLAN.md` quotes your requirements verbatim as R1, R2... and is disposable after the task.
- You already know exactly what to touch.

## Token habits
- Clear between unrelated tasks; hand off with `NOTES.md`.
- Prefer a focused compaction instruction over a generic one.
- Trim deterministic output before it enters context.
- Keep long procedures in on-demand skills, not in always-loaded instruction files.
- Keep the system prompt and tool definitions stable to preserve prompt caching.
