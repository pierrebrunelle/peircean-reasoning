# Peircean-Schön Reasoning Framework

A structured decision-making framework for AI coding agents, grounded in **Peirce's abductive logic**, **Schön's reflective practice**, and **formal decision theory**.

Drop it into any AI coding assistant. One framework, every platform.

---

## Why

Most AI agents default to pattern-matching: they see a problem and jump to the most statistically common solution. This works until it doesn't — when the problem is novel, when trade-offs matter, or when the "obvious" fix causes ruin downstream.

This framework forces a different mode:

- **Abduction** over pattern-matching — generate hypotheses from anomalies, not from frequency.
- **Decision Nodes** over gut calls — enumerate acts, events, and payoffs before committing.
- **Inversion** over confirmation — actively try to falsify the chosen path before executing.
- **Circuit Breakers** over sunk-cost patching — halt and re-abduce when reality diverges.

The result: agents that reason about *why* before *how*, and that know when to stop.

---

## The 5 Phases

| Phase | Core Question |
|-------|---------------|
| **1. Abduction** | What anomaly violates the mental model? What is the simplest explanation? |
| **2. Decision Node** | What are the acts, events, outcomes, and expected utilities? |
| **3. Inversion** | Under what conditions is the chosen act wrong? Does the worst case cause ruin? |
| **4. Execution** | Is the hypothesis grounded, objectively satisfactory, and falsification-proof? |
| **5. Post-Mortem** | What was the delta between prediction and reality? What prior needs updating? |

Read the full framework: [FRAMEWORK.md](FRAMEWORK.md)

See it applied to a real coding decision: [examples/decision-node-example.md](examples/decision-node-example.md)

---

## Quickstart

### Copy-paste (any platform)

1. Find your platform below.
2. Copy the file to the specified location in your project.

### One-liner installer

```bash
curl -fsSL https://raw.githubusercontent.com/pierrebrunelle/peircean-reasoning/main/install.sh | bash
```

Or clone and run directly:

```bash
git clone https://github.com/pierrebrunelle/peircean-reasoning.git
cd peircean-reasoning
./install.sh
```

Or non-interactively:

```bash
./install.sh --platform cursor-rule --target ~/my-project
```

---

## Platform Support

| Platform | File | Copy to | Notes |
|----------|------|---------|-------|
| **Cursor** (rule) | [`peircean-reasoning.mdc`](platforms/cursor-rule/peircean-reasoning.mdc) | `.cursor/rules/` | Always-on via `alwaysApply: true` |
| **Cursor** (skill) | [`SKILL.md`](platforms/cursor-skill/SKILL.md) | `~/.cursor/skills/peircean-reasoning/` | Agent picks it up by keyword match |
| **Claude Code** | [`CLAUDE.md`](platforms/claude-code/CLAUDE.md) | Project root | Auto-loaded every session |
| **GitHub Copilot** | [`copilot-instructions.md`](platforms/github-copilot/copilot-instructions.md) | `.github/` | Auto-loaded in Copilot Chat |
| **Windsurf** | [`.windsurfrules`](platforms/windsurf/.windsurfrules) | Project root | Auto-loaded every session |
| **Cline** | [`.clinerules`](platforms/cline/.clinerules) | Project root | Auto-loaded every session |
| **AGENTS.md** | [`AGENTS.md`](platforms/agents-md/AGENTS.md) | Project root | Emerging multi-agent convention |
| **Any LLM API** | [`system-prompt.md`](platforms/system-prompt/system-prompt.md) | N/A | Paste into system prompt |
| **OpenAI Custom GPT** | [`instructions.md`](platforms/openai-custom-gpt/instructions.md) | N/A | Paste into GPT builder instructions |

---

## Philosophy

**Charles Sanders Peirce** introduced *abduction* — inference to the best explanation — as the engine of scientific discovery. Unlike deduction (which preserves truth) or induction (which generalizes from samples), abduction generates new hypotheses from surprising observations. The Pragmatic Maxim grounds these hypotheses: if a hypothesis has no observable consequences, it is meaningless.

**Donald Schön** described how expert practitioners *reflect-in-action* — they don't just plan and execute, they continuously monitor whether reality matches their model, and adjust mid-course. The "Circuit Breaker" in this framework operationalizes Schön's insight: when execution diverges from expectations, stop and re-theorize rather than patching forward.

**Decision Theory** provides the formal scaffold. A Decision Node forces explicit enumeration of acts, events, and payoffs — making implicit trade-offs visible. Inversion (falsification) guards against confirmation bias. Bayesian updating closes the loop by permanently adjusting priors after each decision.

---

## Variants

The repo ships three densities of the same framework:

| Variant | Lines | Best for |
|---------|-------|----------|
| **Full** ([FRAMEWORK.md](FRAMEWORK.md)) | ~50 | Human reading, reference |
| **Standard** (most platform files) | ~35 | Platforms with no size limit |
| **Compact** ([cursor rule](platforms/cursor-rule/peircean-reasoning.mdc)) | ~30 | Token-constrained contexts |
| **Terse** ([system-prompt](platforms/system-prompt/system-prompt.md)) | ~25 | Raw LLM API, Custom GPTs |

All encode identical logic. Choose based on your token budget.

---

## Contributing

To add support for a new platform:

1. Create `platforms/<platform-name>/` with the appropriately named config file.
2. Use the standard or compact variant as a starting point.
3. Add any required metadata/frontmatter for the platform.
4. Update the platform matrix in this README.
5. Add the platform to `install.sh` (the `PLATFORMS`, `PLATFORM_SRC`, `PLATFORM_DEST`, and `PLATFORM_LABEL` arrays).
6. Open a PR.

---

## License

[MIT](LICENSE)
