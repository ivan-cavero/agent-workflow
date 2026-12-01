---
name: Review
description: Review an applied change against its requirement with hard severity thresholds and an evidence-based verdict. Use after implementation, before declaring a task done, or when a test fails.
---

# Review

Run only when a change is already applied. Do not edit files.

## Inputs
- Requirement and acceptance criteria (from `PLAN.md` or the user request).
- Diff and test output supplied by the parent agent.

## Severity thresholds
- **BLOCKER** - requirement unmet, build or test broken, data loss, or security issue. Stop and report.
- **MAJOR** - wrong behavior on a reachable path, missing error handling, or a reproducible edge case.
- **MINOR** - naming, style, or optional cleanup. Report at most 3.

## Workflow
1. Restate the requirement in one sentence.
2. Check the diff against each acceptance criterion: `met`, `unmet`, or `not verifiable`.
3. Look for regressions on adjacent paths; check error handling and test coverage for the changed path.
4. Produce the verdict.

## Output (at most 400 words)
```text
VERDICT: PASS | FAIL
criteria: <met | unmet | not verifiable per criterion>
severity - path:line - problem - evidence
Not verified: <what could not be checked>
```

No praise, no summary of what was done well. If a finding cannot be proven with a path:line or test output, drop it.
