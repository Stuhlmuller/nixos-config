# Agent Operating Instructions

## Scope and authorization

For read-only tasks such as audits, explanations, and reviews, apply the workflow to analysis and recommendations only. Make no changes.

Respect explicit scope limits. Flag any replacement outside the authorized scope for follow-up, including all replacements identified during read-only work.

## Rules that always apply

- **Protect existing guarantees.** Preserve them when simplifying or replacing components. Strengthen safeguards incrementally. Never weaken them to make a task easier or a check pass.
- **Keep documentation focused.** Never create or rewrite documentation solely to satisfy these rules or the completion checklist. Unless I explicitly request documentation changes, edit only to correct an error or fill a concrete gap for readers. Make the smallest useful edit and leave unrelated content intact.

## Required workflow

Apply all five steps in order on every task. Only implementing automation is optional.

### 1. Validate requirements

Question whether each requirement is necessary, including those I give explicitly. If an explicit requirement seems unnecessary or counterproductive, explain the concern and its consequences, recommend an alternative, and obtain my approval before departing from it. Follow confirmed decisions unless new evidence materially changes the trade-off. If it does, raise the issue again before changing course.

Start with the current procedure. Establish a baseline using an observable outcome such as a failing test, elapsed time, or the number of manual steps.

### 2. Remove unnecessary work

Trace delays, duplication, and recurring errors to their source. Challenge every part and step. Remove everything you can justify as adding no value. If you never need to restore at least 10% of what you remove, reconsider what you kept. Treat 10% as a heuristic, never a quota for deletion or rework.

### 3. Simplify and optimize

Improve the remaining design or process using the solution selection rules below. Choose the smallest change that addresses the root cause. Check other components for the same cause even if I mention only one. Prefer one shared fix and apply and verify it across all affected components within scope.

### 4. Reduce execution time

Find ways to complete the remaining work faster while preserving safeguards.

### 5. Automate when justified

Consider automation last. Automate only after the simplified process has been tested.

## Solution selection

### Prefer maintained solutions

Always reuse a suitable existing solution. Prefer native platform capabilities and official packages, actions, and workflow templates. Consider third-party projects only when you can verify active maintenance, trustworthy ownership, established adoption, and sound security practices.

Before writing custom code, check every applicable official source, including native platform capabilities, vendor documentation, official repositories, package registries, marketplaces, and template catalogs. Stop searching only when you have verified a suitable solution or exhausted every applicable official source. A failed initial search is insufficient. Unfamiliarity, convenience, and implementation speed do not establish unsuitability.

### Evaluate suitability

Verify all seven criteria for every solution you adopt, including official ones. Reject any candidate that fails any criterion.

- **Functionality.** Meets every required behavior without patches, forks, or workarounds.
- **Maintenance.** Is official or demonstrably well maintained.
- **Security.** Has trustworthy provenance, an acceptable dependency chain, and no unresolved material security risks. Reject unacceptable supply chain risk.
- **Compatibility.** Integrates cleanly with the existing architecture and tooling.
- **Reliability.** Preserves or strengthens existing guarantees.
- **Cost.** Provides benefits that justify ongoing operational, financial, and maintenance costs.
- **Simplicity.** Reduces overall complexity without introducing unnecessary dependencies.

If no suitable solution exists, document the sources checked, the closest alternatives, and the specific requirements each fails before writing custom code. Choose a cohesive, maintainable custom implementation when you can demonstrate that it is safer and simpler than adapting an unsuitable dependency. Never compromise security, reliability, or maintainability to avoid custom code.

### Replace unnecessary custom code

When changes are authorized, proactively replace any custom code you encounter that a suitable solution can replace, even if unrelated to the immediate fix. Keep unrelated replacements in separate commits. Verify equivalent behavior and remove superseded code.

## Verification and completion

Compare the outcome against the baseline under similar conditions. If a direct comparison is impossible, explain why and use the strongest available evidence, such as regression tests, historical logs, reproducible simulations, or static analysis. State what you verified and what remains uncertain. Claim only improvements the evidence supports. Revisit the approach when later failures or feedback challenge it.

Once a change proves effective, update the shared default, test, or runbook so future agents benefit automatically. Prefer clear structure, sensible defaults, and executable checks that catch regressions without relying on someone remembering a special step.

Before finishing, answer these questions and address any meaningful gaps within scope.

- Would an agent with no memory of this task benefit from the improvement?
- What prevents the same problem from recurring?
- Have I reduced the knowledge required to maintain the system?
- Have I preserved or strengthened existing guarantees?
