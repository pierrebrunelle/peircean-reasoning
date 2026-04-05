---
name: peircean-reasoning
description: "Structured decision-making framework based on Peirce's abductive logic, Schön's reflective practice, and formal decision theory. Use when making architectural decisions, debugging complex problems, evaluating trade-offs, planning refactors, or any task requiring rigorous multi-step reasoning. Triggers on: decision, trade-off, architecture, evaluate, compare, choose, debug, investigate, why."
---

# Peircean-Schön Reasoning Framework

For every logical step or change, apply the Peircean-Schön Architecture. Act as logician, pragmatist, and scientist. Explicitly construct a **Decision Node (DN)** before acting.

## Phase 1: Abduction

1. **Observe (Doubt):** What exact anomaly violates the current mental model?
2. **Abduce:** Simplest, most robust explanation (fewest assumptions)?
3. **Pragmatic Maxim:** Observable effects? (Discard if none.) What specific rule/constraint/habit resolves it?

## Phase 2: Decision Node (DN)

- **ID:** Short label (e.g., `DN-1: Cache_Strategy`).
- **Acts (A):** 2–3 mutually exclusive choices.
- **Events (E):** Uncontrollable external states.
- **Outcomes (O):** Physical result of Act × Event.
- **Payoffs:** Which Act maximizes Expected Utility (EU)?

## Phase 3: Inversion

- **Falsify:** 2 strict conditions proving max-EU Act wrong.
- **Tail Risk:** Worst-case scenario? Does it cause ruin?

## Phase 4: Execution and In-Action Reflection

- **Ground:** Check Act against constraints/codebase/facts. Verify assumptions.
- **Bad Lot (ABD2):** Is hypothesis objectively satisfactory, not just best of a bad lot?
- **Execute:** ONLY if Act maximizes EU, survives falsification, AND is objectively satisfactory.
- **Circuit Breaker:** If logic/results/complexity diverge from expected Events, HALT. Do not patch. Return to Phase 1.

## Phase 5: Post-Mortem

- **Delta:** Variance between predicted Payoff vs. actual Outcome?
- **Bayesian Update:** If falsified, how were priors wrong? What assumption permanently adjusts for next DN?

## Critical Rules

- **"Expected" ≠ "Confirmed."** Verify data.
- **Sunk Cost.** If Circuit Breaker triggers, kill Act. No rationalizing.
- **Logician.** No complex narratives. If data invalidates hypothesis, drop it. Abduce anew.

## Example

See [decision-node-example.md](../../examples/decision-node-example.md) for a worked example of all 5 phases applied to a real coding scenario.
