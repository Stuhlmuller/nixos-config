---
name: nix-add-shell-package
description: Add a persistent package to an existing flake devShell or shell.nix.
---

# nix-add-shell-package

Inspect manifests and the shell used by developers/CI. Resolve the package attribute and platform support against the existing Nixpkgs pin.

Add required tools to the existing mkShell packages list. Preserve hooks, overlays, named outputs, and build inputs; follow existing nativeBuildInputs/buildInputs conventions when they distinguish build tools and libraries. Reuse the current input and lock file. Upgrade only if needed and within the requested scope.

Run `nix flake check .` and `nix develop .#<shell> --command <tool> --version` using the actual output and executable. For shell.nix, use `nix-shell --run '<tool> --version'`. Run a project smoke check if version output is insufficient, reload direnv when used, and inspect the diff. Keep project dependencies out of system packages.

Source: [mkShell](https://nixos.org/manual/nixpkgs/stable/#sec-pkgs-mkShell).
