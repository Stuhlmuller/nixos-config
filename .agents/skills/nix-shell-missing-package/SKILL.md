---
name: nix-shell-missing-package
description: Run a missing command in a temporary Nix shell without installing it globally.
---

# nix-shell-missing-package

Identify the executable and its Nixpkgs attribute; these may differ. Inspect the project shell first. If it already provides the tool, use `nix develop . --command <command> <args>`, or `nix-shell --run '<command> <args>'` for shell.nix.

For a one-off tool, use `nix shell nixpkgs#<attribute> --command <command> <args>`; omit `--command` for an interactive shell. Legacy equivalent: `nix-shell -p <attribute>`. Verify with a harmless help/version command and check platform support.

The ad hoc registry input can differ from the project's pin. For a persistent project requirement, edit the existing devShell instead. Avoid global installs or system rebuilds. A tool-run child shell cannot modify the user's already-open terminal; give the invocation needed there.

Sources: [Nix shell](https://releases.nixos.org/nix/nix-2.18.0/manual/command-ref/new-cli/nix3-shell.html), [nix-shell](https://nix.dev/manual/nix/stable/command-ref/nix-shell.html).
