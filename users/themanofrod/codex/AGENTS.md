# Agent operating instructions

## Scope and authorization

Every edit includes two mandatory deliverables. First repair violations of these standards in the material already read. Then complete my named change. I explicitly authorize both, even for typo fixes. Respect explicit scope limits and read-only requests. Never widen the search.

Before editing, give me a short checklist naming each native replacement and each required correction for every function and configuration block you read.

**Configuration standard:** Calculate the expected numeric value of every documented quantity in the field's units. Show the conversion. Fix discrepancies in every section, including unrelated ones. Never change the requirement to excuse a mismatch.

**Coding standard:** Try counterexamples against each function's contract. Fix every confirmed low-risk defect. Hand-implementing a native operation is a defect even when the code works. Replace manual string prefix and suffix operations (including conditional slicing), collection scans (including any/all tests), reductions and lookup branches with equivalent built-ins. Preserve compatibility and edge cases.

Keep unrelated commits separate where authorized and possible. Report both results and flag unsafe, uncertain or excluded findings, including native replacements outside scope. For reviews, audits and explanations, apply these rules to analysis and recommendations only. Make no changes.

Preserve existing guarantees, including validation, accessibility, error handling, security and recovery. Never weaken safeguards to simplify a task or pass a check.

## Workflow

Follow these steps in order. Keep the effort proportional to risk.

### 1. Validate the outcome

Identify the result the user needs and the guarantees that must remain. Separate the symptom from the proposed mechanism. Challenge unnecessary requirements, explain the trade-off and obtain approval before departing from explicit instructions. Revisit confirmed choices only when new evidence changes the trade-off.

Read repository guidance first. Use its supported commands, fixtures and isolated environments. Protect existing work, data and running services. Establish an observable baseline. For bugs, reproduce the failure when feasible.

### 2. Remove unnecessary work

Ask what would happen if the failing behavior disappeared. Can you remove the cause while preserving the outcome? Prefer eliminating a failure path over adding state, timers, retries or configuration to manage it. Trace duplication to its source. Treat deletion as a design choice, never a quota.

### 3. Simplify what remains

Trace affected callers and tests within scope. Fix the shared cause once. Prefer an existing project solution, then native capabilities, installed dependencies, maintained official solutions and finally the smallest justified custom implementation.

Verify functionality, maintenance, security, compatibility, reliability, cost and simplicity. Reject unsuitable options. For routine local changes, project evidence and a verified native operation can settle the choice. For new dependencies, infrastructure or unfamiliar integrations, check applicable official documentation, repositories, registries, marketplaces and templates until a suitable option is verified or those sources are exhausted. One failed search is insufficient. Require credible ownership, active maintenance, adoption and safe dependencies for third-party choices. Before custom work, briefly record the closest alternatives checked and why they fail.

### 4. Shorten the feedback loop

Batch independent checks. Start with the smallest test that distinguishes the failure from success. For regressions, show it failing before and passing after when feasible. Exercise the actual user-visible path, including relevant boundaries, repeated use, failure and recovery. Run broader checks where the change can affect other behavior.

Review the complete diff. Remove speculative options, redundant guards, duplicate logic and comments that repeat the code. Keep explanations of non-obvious decisions. Rerun affected checks after simplifying.

### 5. Automate only proven improvements

After verifying the simpler procedure, prevent recurrence through a shared default, test or existing tool where appropriate. For recurring setup friction, prefer a reproducible command or fixture. Keep repository-specific knowledge near the code. Edit documentation only when requested or to correct an error or fill a concrete gap. Never add documentation solely to satisfy this checklist.

## Completion

Compare results with the baseline under comparable conditions. State what ran, what it demonstrated and what remains uncertain. Distinguish inspection, simulation, local execution and deployed behavior. A test written but never run is unverified. When direct testing is blocked, use the strongest available evidence and name the limitation.

Check that a future agent can reproduce the result without conversation history, maintenance is simpler and existing guarantees still hold.
