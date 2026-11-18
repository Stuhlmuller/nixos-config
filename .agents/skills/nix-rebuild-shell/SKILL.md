---
name: nix-rebuild-shell
description: Reload or rebuild a project Nix development shell after configuration changes, including direnv.
---

# nix-rebuild-shell

Inspect flake.nix, flake.lock, shell.nix, and .envrc to identify the active shell. Keep lock pins: rebuilding is not a dependency upgrade.

Exit an old interactive shell and re-enter `nix develop .` or `nix develop .#<name>`. In automation, use `nix develop . --command <project-smoke-command>` instead of a blocking interactive session. For legacy projects, re-enter `nix-shell`.

With direnv, run `direnv reload` and `direnv exec . <project-smoke-command>`. Review changed .envrc code before `direnv allow .`. With nix-direnv manual reload enabled, use its generated `nix-direnv-reload` helper. Check for fallback to a stale environment; old tools working does not prove the new build succeeded.

Capture the first useful failure, adding `--show-trace` when needed, and fix the expression, package, or platform issue. Do not delete flake.lock, clear the store, collect garbage, or rebuild the OS to refresh a project shell. Verify the changed tool or project command in the new environment.

Sources: [nix develop](https://nix.dev/manual/nix/stable/command-ref/new-cli/nix3-develop.html), [direnv](https://direnv.net/man/direnv.1.html), [nix-direnv](https://github.com/nix-community/nix-direnv).
