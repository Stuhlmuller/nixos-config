---
name: nix-add-flake
description: Add or extend flake.nix for a reproducible project development shell.
---

# nix-add-flake

Inspect existing Nix files, project manifests, CI commands, and supported platforms. Extend existing outputs and pins rather than replacing a flake. Put project tools in the project shell, not system packages.

For a new flake, adapt this minimal example to the required tools and platforms. Follow the project's release policy when choosing the input branch; no flake-utils dependency is needed.

```nix
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
  outputs = { nixpkgs, ... }:
    {
      devShells = nixpkgs.lib.genAttrs [ "aarch64-darwin" "aarch64-linux" "x86_64-linux" ]
        (system: let pkgs = import nixpkgs { inherit system; }; in {
          default = pkgs.mkShell {
            packages = [ pkgs.git ];
          };
        });
    };
}
```

Check Nix is installed and nix-command/flakes are enabled. Prefer per-command `--extra-experimental-features "nix-command flakes"` over changing global settings when necessary.

Run `nix flake lock`, `nix flake check path:.`, and `nix develop path:.#default --command <project-smoke-command>`, replacing the placeholder with a real check. Inspect ignored files/secrets before using `path:.`, which includes untracked files. Ordinary Git-backed `.` flakes require new source files to be tracked. Commit flake.lock with flake.nix; keep secrets out of Nix expressions and shell hooks.

Sources: [Flakes](https://nix.dev/manual/nix/stable/command-ref/new-cli/nix3-flake.html), [mkShell](https://nixos.org/manual/nixpkgs/stable/#sec-pkgs-mkShell).
