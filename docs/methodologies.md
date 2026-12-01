# Methodologies compared

How this workflow relates to SDD, ODD, RPI, TDD and instruction-file guidance. Evidence quality is stated for each: **read** means the page was read directly; **summary** means only a search-result summary was seen.

## SDD - Spec-Driven Development
Write the specification before the code; it is the source of truth that the agent plans, tasks and is checked against.

Three levels (Boeckeler, Thoughtworks, via a summary on [Tellez's blog](https://juliantellez.com/blog/what-spec-driven-development-is), read):
| Level | Meaning |
|---|---|
| Spec first | Careful spec, agent builds, spec discarded with the task |
| Spec anchored | Spec kept and evolved with the feature |
| Spec as source | Only the spec is edited; code is generated |

Tools: GitHub Spec Kit (constitution, specify, plan, tasks, implement), OpenSpec (propose, apply, archive; good for existing code), Kiro (requirements, design, tasks with approval gates). Comparison posts (summary): <https://stuartleo.com/articles/spec-driven-development-tools-compared>.

Evidence: [arXiv 2608.25202](https://arxiv.org/abs/2608.25202) (abstract read; 21 interviews, 266 repos). Most positive evidence comes from tool vendors. Practitioners use SDD selectively, mostly for new features; agents behave more reliably but planning and review costs rise; implementation detail helps agents yet makes specs decay; spec-to-code checks happen when work completes, not continuously.
One practitioner report (Tellez, read) found repetitive markdown and parts of the spec ignored, with a false sense of control.

## ODD - Organic Driven Development
Not a standard. It is the protocol of the Gentle AI project, which used SDD first and made ODD the default. There are no papers; numbers come from the project's own benchmarks. Docs read: [usage](https://github.com/Gentleman-Programming/gentle-ai/blob/main/docs/usage.md), [trigger rules](https://github.com/Gentleman-Programming/gentle-ai/blob/main/docs/trigger-rules.md). Overview article: <https://www.webreactiva.com/blog/odd-vs-sdd>.

Protocol: authorize (read-only stays read-only) -> explore -> resolve uncertainty -> classify -> track before the first write -> implement task by task -> close.
Ideas worth borrowing:
- **Resume test**: work is small if it can be resumed from the request plus `git diff`. File counts never decide.
- **One feature document** for large work, with numbered specs quoting the user's exact words, tasks, and an append-only log.
- **Handoff by reference, not paraphrase**: workers read the document instead of a rewritten request.
- Commit in small reviewable slices; check items off only with observed proof.

## RPI - Research, Plan, Implement
From Dex Horthy (HumanLayer). Sources: [talk summary](https://borjaperezfrances.com/engineering-brief/ideas/compact-agent-work-into-reviewed-research-and-plans/) (read), [12-factor agents](https://github.com/humanlayer/12-factor-agents/) (summary).
- Keep context small; results degrade well before the window is full (about 40% is a rule of thumb, self-reported, unmeasured).
- Research describes how the code actually works, with file names and line numbers. The plan lists files, snippets and how each step is tested.
- Humans put their effort into reading research and plan. A wrong line of research sends the whole implementation the wrong way.
- Prefer intentional compaction into a reviewed markdown file over generic summarisation.
- Simple changes need none of it.

## TDD with agents
- Red/green TDD as a one-line instruction ([Willison](https://simonwillison.net/guides/agentic-engineering-patterns/red-green-tdd/), read): write tests, confirm they fail, then implement.
- [Fowler's experiment](https://martinfowler.com/articles/exploring-gen-ai/tdd-in-the-agent-loop.html) (read): agents often skip the red step or over-implement; TDD runs scored slightly worse than non-TDD on small greenfield tasks; non-TDD runs designed everything upfront. Tiny sample, quality judged mostly by a model.
- Takeaway: ask for test-first and require proof that the test failed for the right reason, but treat it as an option, not a law.

## Instruction files (AGENTS.md and similar)
From [Schmid's write-up](https://www.philschmid.de/writing-good-agents) of an ETH Zurich study (write-up read, paper not read):
- Auto-generated files lowered success by about 3% and raised cost by over 20%; human-written files helped about 4% and raised cost up to 19%.
- Codebase overviews did not help navigation. Leave out style rules a linter can enforce.
- Keep it short (under about 300 lines; one team keeps under 60), use progressive disclosure, prefer `file:line` pointers over copied code.
- A different study (summary only) reported 28% lower runtime with such files, so effects vary.

## Agentic engineering vs vibe coding
Karpathy's framing (summaries only): vibe coding accepts output unread; agentic engineering keeps an accountable engineer, defined tasks, isolated branch or worktree per task, tests and review. Review becomes the bottleneck.

## How this repo's workflow maps
| Practice | Where it lives |
|---|---|
| Resume test instead of file counts | `research` agent, `rpi` skill |
| Research then plan, human review | [workflow.md](workflow.md) steps 2-3 |
| Plan quotes requirements verbatim (R1, R2...) | `research` agent |
| Plan is disposable, not anchored | `research` agent |
| Independent verifier with thresholds | `verify` agent |
| Short instruction files, skills on demand | [decisions.md](decisions.md) |

## Not confirmed
- No independent study compares ODD with SDD.
- No study shows a cheap model benefits more from a detailed plan.
- The ETH Zurich paper and Karpathy's talks were not read directly.
