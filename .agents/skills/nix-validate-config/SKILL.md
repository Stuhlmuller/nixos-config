---
name: nix-validate-config
description: Check Nix flakes and build affected outputs without activating the operating system.
---

# nix-validate-config

Identify the host OS, outputs, and repository validation commands. This repo configures nix-darwin on Apple silicon; Linux NixOS activation commands do not apply to the Mac host.

Inspect the diff, check the flake, and build the affected output. Here use `make check` and `make build`; HOST defaults to macbook-pro-m4. Plain `make` activates the system, so do not use it for validation. Format changed Nix files with the installed nixfmt when appropriate.

For project shells, use `nix flake check .` and `nix develop .#<shell> --command <project-smoke-command>`. For NixOS use `nix build .#nixosConfigurations.<host>.config.system.build.toplevel --no-link`. Substitute actual output names. A Linux build needs a compatible machine or configured builder; Mac evaluation does not prove a Linux build succeeds.

Preserve lock pins. Distinguish evaluation, builds, and runtime tests in the result. Add `--show-trace` when evaluation diagnostics are insufficient. Do not activate, reboot, roll back, or collect garbage as part of validation.

Sources: [NixOS manual](https://nixos.org/manual/nixos/stable/), [Flake checks](https://nix.dev/manual/nix/stable/command-ref/new-cli/nix3-flake-check.html).
