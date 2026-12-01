# Delegation and agent-to-agent communication

When to hand work to a subagent, why, and how agents pass information. Evidence quality is stated: **read** = page read directly; **summary** = only a search-result summary was seen.

## When delegation pays off
- The handoff is clean: read many files, return a short answer (Vercel, [why delegate](https://vercel.com/academy/build-ai-agent-harness/why-delegate), summary).
- The work is independent and has separate edit surfaces.
- The parent's context would otherwise fill with search noise.

## When it hurts
- The decision is the work (choosing between architectures). The subagent returns a compressed summary, not its reasoning (Vercel, summary).
- Every layer of delegation can lose context (Vercel and OpenHands, summary).
- Each call is a fresh run with startup tokens and latency.
- Parallel writers: [Cognition, "Don't Build Multi-Agents"](https://cognition.ai/blog/dont-build-multi-agents) (read). Subagents each misread a nuance, and the final agent must merge the misunderstandings. Two principles: share full context, not just messages; actions carry implicit decisions that can conflict. Default recommendation: a single-threaded linear agent. A 2026 follow-up reportedly says this still holds for parallel-writer swarms (summary only).
- When in doubt, work inline.

## How agents communicate
| Mechanism | How it works | Evidence |
|---|---|---|
| Subagent to parent | Subagent returns a result; the parent only sees the final message | Claude Code and OpenCode docs (read) |
| Subagent to subagent | Only when the parent names them, in Claude Code | [Claude Code subagents](https://code.claude.com/docs/en/sub-agents.md) (read) |
| Agent teams | Teammates message each other and share a task list | [Claude Code agent teams](https://code.claude.com/docs/en/agent-teams.md) (read); experimental, off by default |
| Shared files / blackboard | Agents read and write a common space | Generic summaries only; nothing specific to coding agents |
| A2A protocol | Open standard between agents of different systems | Summary only; not relevant to a single local setup |

Anthropic's multi-agent research system (read) runs subagents synchronously: the lead cannot steer them and they cannot coordinate. They list this as a bottleneck they expect to lift later.

Claude Code docs recommend teams for parallel exploration, review, debugging with competing hypotheses, and independent modules; and a single session or subagents for sequential or same-file work. Teams use significantly more tokens. Enabling them changes ordinary delegation: a subagent Claude names may launch as a teammate without being asked.

## Rules adopted
1. Subagents do not talk to each other. The parent mediates.
2. Files are the handoff channel: `research/<topic>.md` and `PLAN.md` persist the reasoning that a summary would lose.
3. Subagents are read-only, except `research`, which may write only `PLAN.md` and `research/**`.
4. Never two writers on the same files. Parallelise only genuinely independent fronts.
5. Search count alone is not a trigger; the clean-handoff test is.
6. Do not enable agent teams by default.
7. Ask subagents for evidence (`path:line`, test output), not just conclusions.

## Task brief template
Every delegation states:
```text
Objective:   <one sentence>
Context:     <decisions already made, files already read, constraints>
Output:      <exact shape and max length>
Tools:       <what it may use>
Stop when:   <condition, or what to do if a fact is missing>
```
Without this, subagents duplicate work or misread the task (Anthropic multi-agent research, Cognition).

## Not confirmed
- The 2026 Cognition follow-up and A2A details were not read.
- No study of agent coordination specific to coding was found.
