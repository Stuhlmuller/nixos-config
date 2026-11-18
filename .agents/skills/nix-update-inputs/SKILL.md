---
name: nix-update-inputs
description: Update selected flake.lock dependencies and validate the resulting changes.
---

# nix-update-inputs

Inspect inputs, follows relationships, lock pins, and pre-existing edits. Establish which dependencies the user requested.

Use `nix flake update <input>` for a selected input; use `nix flake update` only when all inputs are in scope. Check installed `--help` for older syntax. Do not delete flake.lock to force updates.

Review direct and transitive lock changes. Run flake checks and affected builds or shell smoke commands. In this repo, `make check` and `make build` validate the selected nix-darwin host without activation. Report unavailable platform checks. If reverting, restore only this task's changes.

A dependency update does not authorize activation. Do not run plain `make`, `make switch`, or an OS rebuild unless applying the system was requested. Report changed inputs and validation results.

Source: [nix flake update](https://nix.dev/manual/nix/stable/command-ref/new-cli/nix3-flake-update.html).
