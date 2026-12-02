---
name: babeltele
description: Use automatically for agent-authored working notes, including scratch notes used only within the current task, and agent-to-agent handoffs. Keep final replies and deliverables in plain English.
---

Default to BabelTele whenever writing working notes such as plans, findings, hypotheses, and next actions, including on short tasks when notes are useful. Write compact notes directly when practical. Use the offline encoder for longer English working notes. Continue normally when the task needs no written notes. These instructions govern written working notes.

- Keep user messages, source material, tool inputs and outputs for the underlying task, and user-facing commentary in their original form. Pass only agent-authored working notes to the encoder. Keep exact identifiers, commands, quotations, and critical constraints in plain text alongside the summary when needed.
- Run the offline Rust encoder with `babeltele --kind prose --lang en --level 2 --optimize tokens --stats < notes.txt`. Use compact notes only when the reported token count drops and the meaning survives. Otherwise, keep the English notes. Use English notes if no executable is available. [Upstream CLI](https://github.com/lukaszgryglicki/babeltele#usage)
- Keep encoded notes in agent-only working context. Before delivering anything, expand the relevant notes into plain English and check details against the original evidence. Use `babeltele --legend` for unfamiliar symbols. Resolve ambiguities from the original notes or evidence because the encoder has no reverse command. Preserve literal code, names, and quotations as required.
