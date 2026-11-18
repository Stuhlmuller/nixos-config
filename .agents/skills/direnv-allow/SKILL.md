---
name: direnv-allow
description: Review and authorize a project .envrc using direnv allow and verify loading.
---

# direnv-allow

Locate the effective .envrc, including parent directories. Read it and sourced scripts before authorization: it executes shell code. If trust or unexpected behavior is unresolved, explain the specific issue before allowing it.

Preserve existing content. When adding integration, use `use flake` only after verifying nix-direnv is available; use `use nix` for shell.nix. Ignore `.direnv/` in the project .gitignore. Do not commit secrets or source unpinned remote setup scripts.

Run `direnv allow .` from the reviewed project root, then `direnv status` and `direnv exec . <tool> --version` with an expected project tool. Authorization alone does not prove evaluation succeeded. Diagnose errors instead of repeatedly allowing the file.

An interactive shell needs its direnv hook to load changes at the next prompt. This repo enables direnv in modules/darwin/programs.nix; inspect effective setup before editing startup files. Child processes cannot export variables into the existing user terminal.

Sources: [direnv](https://direnv.net/man/direnv.1.html), [nix-direnv](https://github.com/nix-community/nix-direnv#flakes-support).
