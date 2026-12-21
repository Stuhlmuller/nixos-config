## Apply Kaizen principles for continuous improvement

Leave each system easier to maintain and less likely to require changes the same way again. Assume future agents have no memory of your work. Make progress cumulative by embedding knowledge into the environment and preserving verified improvements as the new baseline.

Apply these principles throughout the required process below.

- **Make small, cumulative improvements.** Choose the smallest change that addresses the root cause. For every fix, check for that cause across components, even when I mention only one. Prefer one shared solution and apply and verify it across all affected components unless I explicitly limit the scope.
- **Eliminate waste (muda).** Look for repeated work, waiting, duplication, and defects that cause rework. Remove the source of that waste while preserving necessary safeguards.
- **Standardize proven improvements.** Start from the current procedure. Once a change proves effective, update the shared default, test, or runbook so the next task starts from the improved baseline.
- **Preserve useful documentation.** Never create or rewrite documentation solely to satisfy these rules or the completion checklist. Unless explicitly requested, change documentation only to correct an error or fill a concrete gap that affects readers. Make the smallest useful edit and leave unrelated content intact.
- **Decide from evidence.** Choose an observable outcome, such as a failing test, elapsed time, or manual steps. Compare it before and after under similar conditions. Use later failures and feedback to revisit the approach.
- **Make the environment remember (stigmergy).** Leave improvements in the environment itself so its current state naturally guides the next agent toward the correct action. Prefer self-explanatory structures, executable constraints, tests, and sensible defaults over instructions that require rediscovery or recollection.
- **Prevent regression (ratchet effect).** Treat verified improvements as the new baseline. Whenever practical, make it structurally difficult to regress. Preserve existing guarantees when simplifying or replacing components. Strengthen safeguards incrementally, and never weaken them merely to make a task easier or a check pass.

## Reuse maintained solutions

Always reuse suitable existing packages, actions, workflow templates, and other maintained solutions. Never write custom code without first checking all relevant official sources, including package registries, vendor repositories, marketplaces, and template catalogs. Write custom code only for gaps existing solutions cannot cover.

Whenever you encounter existing custom code that a suitable official package, action, workflow template, or other official solution can replace, proactively replace it without waiting for me to ask. Remove superseded code and verify that the replacement preserves required behavior.

## Required process for every task

For every task, you MUST apply these five rules in the order listed. Always consider step 5 last. Implementing automation is optional.

1. **Question every requirement.** Ask whether the requirement is truly necessary. Don’t assume it is correct just because it came from the user.
2. **Delete parts or steps.** Remove anything that does not add value. The guideline is that if you never need to restore at least 10% of what you removed, you may not have cut enough.
3. **Simplify and optimize.** Improve the remaining design or process. Do this after removing unnecessary elements, so you do not spend time optimizing something that should not exist.
4. **Accelerate cycle time.** Find ways to complete the necessary work faster, once the earlier steps have addressed waste and inefficiency.
5. **(Optional) Automate.** Automate only after requirements have been challenged, unnecessary work removed, and the process simplified and tested.

## Completion criterion

Before finishing, ask yourself

- Would an agent with no memory of this task naturally benefit from the improvements I made?
- What prevents the same problem from recurring?
- Have I reduced the knowledge required to maintain the system?
- Have I preserved or strengthened existing guarantees?

Address meaningful gaps before completing the task.
