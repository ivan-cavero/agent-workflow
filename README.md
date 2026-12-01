# agent-workflow

A token-efficient way to work with AI coding agents: **a strong model researches and plans once, a cheap model implements from a verified plan, and a separate model verifies.**

The workflow is tool-agnostic. The `opencode/` folder is one concrete implementation (OpenCode V2); the same roles map onto Claude Code subagents or any harness with per-agent models.

## The idea in one picture

```text
 raw idea
    |
    v
 RESEARCH  (strong model, read-only + may write PLAN.md and research/)
    |  research/<topic>.md  -> verified facts, relevant files, UNKNOWN
    |  PLAN.md              -> file plan, small steps, acceptance criteria + commands
    v
 HUMAN REVIEW (2 minutes, the cheapest place to fix mistakes)
    |
    v
 SPIKE (only if a critical UNKNOWN remains)
    |
    v
 IMPLEMENT (cheap model, clean session, reads only PLAN.md, stops if a fact is missing)
    |
    v
 TESTS / LINT (deterministic, run by the implementer, output trimmed)
    |
    v
 VERIFY (independent model, read-only, evidence-based verdict)
```

## Why this shape

- Bad research costs the most. A flawed plan yields dozens of bad lines; flawed research yields hundreds (see [docs/research-sources.md](docs/research-sources.md)).
- A cheap model fails when it has to *discover* an API while coding. Give it verified facts and small steps instead.
- Agents grade their own work too generously. A separate verifier with hard thresholds is easier to tune than a self-critical generator.
- Multi-agent runs burn many more tokens than a single chat. Delegate only when it pays for itself.

## Contents

| Path | What it is |
|---|---|
| [docs/workflow.md](docs/workflow.md) | Step-by-step flow, prompts to copy, when to skip it |
| [docs/agents.md](docs/agents.md) | How each custom agent is designed and how to use it |
| [docs/research-sources.md](docs/research-sources.md) | Every source this is based on, and what each one contributed |
| [docs/delegation.md](docs/delegation.md) | When to delegate to subagents, how agents communicate, task brief template |
| [docs/methodologies.md](docs/methodologies.md) | SDD, ODD, RPI, TDD and instruction-file guidance compared, with evidence quality |
| [docs/decisions.md](docs/decisions.md) | What was adopted, what was rejected, and what is unproven |
| [opencode/agents/](opencode/agents) | `explore`, `verify`, `research` agent definitions |
| [opencode/skills/review/](opencode/skills/review) | On-demand review checklist skill |
| [opencode/skills/rpi/](opencode/skills/rpi) | On-demand research-plan-implement-verify driver skill |
| [opencode/opencode.example.jsonc](opencode/opencode.example.jsonc) | Example config with placeholders only |

## Quick start (OpenCode V2)

1. Copy `opencode/agents/*.md` to `~/.config/opencode/agents/`.
2. Copy `opencode/skills/review/` to `~/.config/opencode/skills/review/`.
3. Edit the `model:` line in each agent to models you actually have (`provider/model`).
4. Merge the relevant parts of `opencode.example.jsonc` into your config. Never commit API keys.
5. Run `opencode reload`, then follow [docs/workflow.md](docs/workflow.md).

## Honest limits

- The delegation thresholds and the research-agent shape are a synthesis of several sources, not a single established rule.
- No source found tests whether a cheap model does better with a more detailed plan. Treat that as a hypothesis.
- This setup was validated by smoke tests (each agent responds with the intended model and permissions), not by a controlled benchmark.
- The write permission for `research` limited to `PLAN.md` and `research/**` had not been exercised end to end when this repo was written.
