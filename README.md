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
| [opencode/skills/prompt-audit/](opencode/skills/prompt-audit) | Prompt/instruction audit skill (report + proposed diff, no edits) |
| [opencode/commands/prompt-audit.md](opencode/commands/prompt-audit.md) | `/prompt-audit` slash command |
| [install.ps1](install.ps1) / [install.sh](install.sh) | Copy agents, commands and skills into OpenCode's global config |
| [opencode/opencode.example.jsonc](opencode/opencode.example.jsonc) | Example config with placeholders only |

## Quick start (OpenCode V2)

On a new PC:

```powershell
git clone https://github.com/ivan-cavero/agent-workflow.git
cd agent-workflow
./install.ps1                 # Windows
```

```bash
./install.sh                  # macOS / Linux
```

The installer copies `opencode/agents`, `opencode/commands` and `opencode/skills` into `~/.config/opencode/`. Existing files are skipped; pass `-Force` / `--force` to overwrite. Pass `-WithPlugins` / `--with-plugins` to also install the recommended plugins (needs `opencode` on `PATH`).

Then:

1. Edit the `model:` line in each agent under `~/.config/opencode/agents/` to models you actually have (`provider/model`).
2. Merge the relevant parts of `opencode.example.jsonc` into your config. Never commit API keys.
3. Run `opencode reload`, then follow [docs/workflow.md](docs/workflow.md).

Manual alternative: copy the same folders into `~/.config/opencode/{agents,commands,skills}` and merge the example config.

## Prompt audit

`/prompt-audit [path|global]` audits `AGENTS.md`/`CLAUDE.md`, instruction files, OpenCode agents, commands, skills and rules for contradictions, obsolete guidance, brittle paths and dated prompting patterns. It returns a report plus a proposed diff and does not edit files unless you ask. It never reads or quotes API keys or other secrets. See [the skill](opencode/skills/prompt-audit/SKILL.md).

## Recommended plugins

All are optional npm packages installed with `opencode plugin add` (or the installer's `-WithPlugins` flag):

| Plugin | What it adds | Tradeoff |
|---|---|---|
| `@dietrichgebert/ponytail` | Lazy senior dev ruleset, levels and review/audit skills | Injects rules every turn |
| `@tarquinen/opencode-dcp@latest` | Prunes stale context and duplicate tool output | Can invalidate prompt cache; tune in `~/.config/opencode/dcp.jsonc` |
| `cc-safety-net@latest` | Blocks destructive shell commands and secret-file access | Check the `shell` option on Windows |

## Honest limits

- The delegation thresholds and the research-agent shape are a synthesis of several sources, not a single established rule.
- No source found tests whether a cheap model does better with a more detailed plan. Treat that as a hypothesis.
- This setup was validated by smoke tests (each agent responds with the intended model and permissions), not by a controlled benchmark.
- The write permission for `research` limited to `PLAN.md` and `research/**` had not been exercised end to end when this repo was written.
