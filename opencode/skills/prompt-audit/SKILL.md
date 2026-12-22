---
name: prompt-audit
description: Audit agent instructions, AGENTS.md/CLAUDE.md, OpenCode agents, commands, skills and prompt files for contradictions, obsolete guidance, brittle config and dated prompting patterns. Report plus proposed diff; never edits without consent. Use for "/prompt-audit", "audit my instructions", "find prompt contradictions", or reviewing AGENTS.md/CLAUDE.md quality.
---

# Prompt audit

Audit prompt surfaces without changing files. Deliver a report and, when there are actionable findings, a proposed diff. Apply edits only when the user explicitly asks for them.

## Scope

- Default: the current project. Include `AGENTS.md`, `CLAUDE.md`, `CLAUDE.local.md`, nested instruction files, and prompt-bearing files under `.opencode/`, `.claude/`, and `.agents/` (agents, commands, skills, rules, output styles).
- If the user passes a path, audit that path. If the user passes `global`, audit `~/.config/opencode/` and, only if present and relevant, `~/.claude/`.
- Include user-level instruction files only when explicitly named or when `global` is requested. Never widen scope silently.
- Inspect `opencode.json` / `opencode.jsonc` only for prompt-bearing fields (`instructions`, agent/command system text or templates, plugin prompt text). Skip providers, MCP config, environment, auth files and any key/secret values. Never read or quote secrets, tokens, credentials or `.env` files.
- State the final file list in the report. If no prompt surface exists, say so and stop.

## Target model

Classify dated guidance for the model this config actually targets. Use, in order: a model named in the request; the model running this audit or the model pinned in the audited agent/command; otherwise state your assumption. Do not ask unless the choice changes whether a finding is actionable.

## Procedure

1. **Inventory.** List every instruction file and prompt-bearing component: system prompts, tool descriptions, agents, commands, skills, rules, output styles, memory/imported files. Note inclusion order and which files override others.
2. **Provenance.** Use `git blame` / `git log` where available to see what failure each instruction addressed and when. Prefer local history; do not fetch remote content.
3. **Keep vs remove.** Keep what only the author knows: project context, reasons, environment facts, quality bars, real constraints, exact fragile commands, tool contracts, format-pinning examples, safety checks, trigger/routing rules with calibrated urgency. Remove restatements of model defaults, old-model workarounds, and generic advice that adds no local information. Length alone is not cruft; working redundancy is not cruft.
4. **Findings by category.**
   - **Dated prompt text:** pressure/booster language (MUST/NEVER/ALWAYS/CRITICAL everywhere, trait claims, generic "be careful"), reasoning scaffolds ("think step by step", "show your work"), over-specification of judgment (step-by-step choreography, long prohibition lists, padding, example over-indexing), fossils (model-version workarounds, generic verification rituals naming no check, standing delegation mandates, migration-relative wording, patch accretion, unenforced reminders), output-shaping choreography (fixed update cadence, word/line ceilings). Rewrite as plain, scoped statements or positive descriptions of the desired outcome. Keep real prohibitions backed by a stated reason or safety constraint. In agent configs, remove advice that belongs in a supported frontmatter field or tool setting; do not invent fields.
   - **Brittle config:** contradictions between files (quote both; a narrower subagent or directory rule explained by scope is an override, not a conflict), obsolete or hardcoded paths/versions/API claims (verify paths and commands that exist), verbose skills, wrong degrees of freedom, blanket approval gates with no named requester/reason, time-sensitive content, history narratives, trigger-case enumerations.
   - **Tool descriptions:** check contract precision, not brevity. Flag missing "when to use / when not to use", scolding, cross-references, and MUST/NEVER spam; move examples to skills where appropriate. Routing/trigger text may keep urgency.
   - **Architecture-level prompt patterns:** apply only if the audited files contain them (API fossils, redundant subagents, deterministic plans paired with an open-ended executor, token accounting, cache-hostile ordering). Do not force this category onto ordinary config files.
5. **Ignore benign items.** One-line role statements, a single final recap, re-baselining that adds text, proven current prohibitions, trigger urgency, and working redundancy are not findings.
6. **Produce the report** ordered by confidence. For each finding use:

   ```text
   Location: <file>:<line>
   Evidence: "<exact quote>"
   Pattern: <short name, e.g. booster, brittle path, contradiction, dated scaffold>
   Why obsolete: <1-2 sentences tied to the target model or code>
   Confidence: high | medium | low
   Action: remove | rewrite | move | replace | add | flag
   ```

   Start with a 2-3 sentence summary naming the highest-impact findings and counts by category. End with exactly this sentence:

   > This audit did not run your code or prompts, so it has not measured what any change does on your project. Test each change before you rely on it.

   If there are no findings, say the prompt surface is clean and change nothing.
7. **Proposed diff.** Include a unified diff only for high/medium-confidence findings whose action is not `flag`. One finding per hunk; prefer rewrites over bare deletions; keep references, tests and docs in sync. Flag low-confidence items and safety/contract questions in the report only. Do not edit files. If the user later asks to apply changes, apply only the reviewed hunks, then tell the user to re-run the relevant real task, compare like-for-like, and measure cost per completed task before relying on the change.
