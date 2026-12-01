# Sources and what each contributed

Primary sources were read directly unless marked otherwise.

## Anthropic
| Source | Contribution |
|---|---|
| [Building effective agents](https://www.anthropic.com/research/building-effective-agents) | Start simple. Patterns: prompt chaining, routing, orchestrator-workers, evaluator-optimizer. Autonomous agents need stopping conditions. |
| [Effective context engineering](https://www.anthropic.com/engineering/effective-context-engineering-for-ai-agents) | Smallest set of high-signal tokens. Compaction, structured note-taking, subagents returning condensed summaries. |
| [Harness design for long-running apps](https://www.anthropic.com/engineering/harness-design-long-running-apps) | Planner / generator / evaluator split, sprint contracts, hard thresholds, self-evaluation bias. The full harness cost far more than a single agent for higher quality. |
| [Building a C compiler with parallel Claudes](https://www.anthropic.com/engineering/building-c-compiler) | Tests are the ground truth; grep-friendly logs; fast test mode. Large parallel teams are very expensive and not the pattern to copy. |
| [Multi-agent research system](https://www.anthropic.com/engineering/multi-agent-research-system) | Explicit objective, output format, tools and limits per subagent. Scale effort to complexity. Multi-agent costs roughly an order of magnitude more tokens than chat. |
| [Writing tools for agents](https://www.anthropic.com/engineering/writing-tools-for-agents) | Fewer, specific, well-described tools. |
| [Code execution with MCP](https://www.anthropic.com/engineering/code-execution-with-mcp) | Filter results in code before they reach context. |
| [Claude Code best practices](https://code.claude.com/docs/en/best-practices) | Explore, plan, code, commit; plan before coding. (Seen via search summary.) |
| [Claude Code costs](https://code.claude.com/docs/en/costs.md) | Clear between tasks, match model to job, keep teams small. |
| [Claude Code skills](https://code.claude.com/docs/en/skills.md) and [subagents](https://code.claude.com/docs/en/sub-agents.md) | Skill bodies load on use; keep subagent descriptions short. |

## OpenCode V2
- Agents: <https://opencode.ai/docs/agents>
- Compaction: <https://opencode.ai/docs/compaction>
- Skills: <https://opencode.ai/docs/skills>
- Plugins: <https://opencode.ai/docs/build/plugins>
- Config schema: <https://opencode.ai/config.json>

## Research -> Plan -> Implement
Seen through search-result summaries, not read in full. Treat as pointers:
- MIT talk slides on context engineering: <https://people.csail.mit.edu/saman/acpss/talk-2/talk-slides.pdf>
- Write-up of a talk by Dex Horthy (DEV Community): planning is the highest-leverage step, bad research costs the most, validate research manually.
- Zenflow subagent pipelines: <https://docs.zencoder.ai/zenflow/orchestration/subagent-pipelines.md>. A planner writes a plan file, a human approves, a fresh implementer receives it.
- Spec-driven development comparisons: an informal test found a lean spec tool used about half the tokens of a heavy one. One small test, not a controlled study.

## Community
- Agent anatomy and principles: <https://github.com/pshenok/awesome-claude-code-agents>
- Agent authoring guide: <https://github.com/atc-net/atc-agentic-toolkit/blob/main/docs/guides/agent-creation.md>
- Gentle AI trigger rules (inline by default, delegate when it pays): <https://github.com/Gentleman-Programming/gentle-ai/blob/main/docs/trigger-rules.md>
