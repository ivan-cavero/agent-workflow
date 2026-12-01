---
name: Research-Plan-Implement
description: Drive unfamiliar or API-dependent work through research, a written plan, clean implementation and independent verification. Use when a task depends on docs/APIs the parent has not verified, or when the user asks how to work with the research/plan/build/verify agents.
---

# Research -> Plan -> Implement -> Verify

Use the `@research`, `@verify` and `@explore` subagents already installed in `~/.config/opencode/agents/`. The parent (`build`, cheap model) orchestrates; it must not do the research itself.

## When to use
- The task touches an unfamiliar API, SDK, plugin system or doc.
- The requirement is ambiguous or spans more than two files.
- Skip it when the resume test passes: the change is small, risk is contained, and it could be resumed from the request plus `git diff`. File counts never decide.
- `PLAN.md` quotes the user's requirements verbatim as `R1, R2...`; the implementer reads it by reference. Treat the plan as disposable after the task.

## Steps
1. **Research.** Send `@research` the raw idea plus: *Verify the API in the primary docs; do not guess.* It writes `research/<topic>.md` (verified facts with URL or `path:line`) and `PLAN.md` (file plan, ordered steps, acceptance criteria with commands, pitfalls, UNKNOWNs). It may write only those paths.
2. **Review the plan (user).** Read `PLAN.md` before any code. This is the cheapest place to catch a wrong design. If a critical UNKNOWN exists, do not implement yet.
3. **Spike.** Only for a critical UNKNOWN: a throwaway minimal experiment (10-50 lines) run by the parent, result written back into `research/<topic>.md`.
4. **Implement in a clean session.** `/clear`, then: *Implement step 1 of PLAN.md only. Do not investigate; if a fact is missing, stop and tell me.* One step, one file set, tests after each step.
5. **Verify.** `@verify` with the plan's acceptance criteria, the diff, and the test output. It cannot run tests itself. Fix only BLOCKER/MAJOR and re-verify.
6. **Handoff.** Write state to `NOTES.md` before `/clear` between unrelated tasks.

## Rules
- Research that is shallow costs more than no research: the implementer then researches while coding, which is the slowest and most expensive path.
- Never let the implementer add scope. If it needs a new fact, it stops.
- Do not create new agents or teams for this; the routing already exists.
- If `research/` and `PLAN.md` cannot be written, report it instead of silently continuing.
