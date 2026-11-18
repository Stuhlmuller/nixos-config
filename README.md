# nixos-config

`nix-darwin` configuration for Rodman's Apple silicon Mac. Applying it installs
the base command-line tools system-wide and enables `direnv` for project flakes.

## Linux development shell

On x86_64 or ARM64 Linux with Nix and flakes enabled, enter the shell with:

```sh
nix develop
```

Or use it without cloning this repository:

```sh
nix develop github:Stuhlmuller/nixos-config
```

The shell provides the shared CLI tools in `packages/cli.nix`, including Git,
GitHub CLI, Jujutsu, Pi, and `nixfmt`. Ryu is excluded because its pinned binary
is macOS-only. Language runtimes belong in project flakes.

## Onboard the Mac

Complete the one-time prerequisites below, then run `make` from this repository.

### 1. Confirm the target

```sh
uname -m
id -un
scutil --get LocalHostName
```

The expected values are `arm64`, `themanofrod`, and `Rodmans-MacBook-Pro`.

### 2. Install Apple's command-line tools

```sh
xcode-select --print-path >/dev/null 2>&1 || xcode-select --install
```

If an installer opens, finish it before continuing. Then verify Git is ready:

```sh
xcode-select --print-path
git --version
```

See [Apple's installation guide](https://developer.apple.com/documentation/xcode/installing-the-command-line-tools/).

### 3. Install and activate Nix

Use the [official macOS installer](https://nix.dev/install-nix):

```sh
curl -L https://nixos.org/nix/install | sh
. /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh
nix --version
```

Enable flakes before the first system build:

```sh
mkdir -p "$HOME/.config/nix"
touch "$HOME/.config/nix/nix.conf"
grep -qxF 'extra-experimental-features = nix-command flakes' "$HOME/.config/nix/nix.conf" ||
  printf '%s\n' 'extra-experimental-features = nix-command flakes' >> "$HOME/.config/nix/nix.conf"
nix config show experimental-features
```

The final command should list both `nix-command` and `flakes`.

### 4. Install Homebrew

The graphical applications are managed as Homebrew casks through nix-darwin.
Install Homebrew before applying the configuration:

```sh
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
eval "$(/opt/homebrew/bin/brew shellenv)"
brew --version
```

See [Homebrew's installation guide](https://docs.brew.sh/Installation).

### 5. Clone the configuration

```sh
mkdir -p "$HOME/github-repositories"
git clone https://github.com/Stuhlmuller/nixos-config.git "$HOME/github-repositories/nixos-config"
cd "$HOME/github-repositories/nixos-config"
```

### 6. Build and apply the system

Run the default workflow. It checks and builds the configuration before asking
for administrator access to activate it:

```sh
make
```

Open a new Terminal after it finishes, then verify the installed system and
tools:

```sh
make verify
```

## Apply later changes

From this repository, run:

```sh
make
```

Use `make check` to validate only, `make build` to build without activating,
`make switch` to activate without rebuilding first, or `make help` to list all
available commands. Override the configuration for another host with
`make HOST=<host-name>`.

The configuration installs `curl`, Jujutsu (`jj`), `ryu`, Git/GitHub CLI, GnuPG, `jq`, `nixfmt`, and
`ripgrep` for all users. It also installs the Obsidian and Zed apps, the
Obsidian app CLI, and the Codex CLI; enables Starship with its default prompt;
and installs MesloLGS Nerd Font. Language runtimes, services, and infrastructure
CLIs belong in project flakes.

## Commit and stack pull requests

Use `jj` for commits and [jj-ryu](https://github.com/dmmulroy/jj-ryu) for
stacked PRs. Git remains installed for backend interoperability. Ryu's official
Apple silicon release is pinned in `packages/jj-ryu.nix`.

The managed jj config uses Rodman's existing name, email, and GPG signing key
when `USER=themanofrod`. The private key must already be available to GnuPG.
User and repository jj configuration can override these defaults.

After applying with `make`, initialize each existing Git checkout once:

```sh
jj git init --colocate
gh auth login                 # Once, if GitHub CLI is not already authenticated
ryu auth github test
```

Create one bookmark per PR in a linear stack:

```sh
jj git fetch
jj new 'trunk()'
# Edit files for the first PR; jj snapshots changes automatically.
jj commit -m "Add first change"
jj bookmark create feat-first -r @-
# Edit files for the second PR.
jj commit -m "Add second change"
jj bookmark create feat-second -r @-
ryu track --all
ryu submit --dry-run
ryu submit
```

To revise a PR, run `jj edit feat-first`, edit its files, then
`jj new feat-second` to return above the stack before running `ryu submit`.
Jj rebases descendants automatically. Use `ryu sync` to sync with the remote.

## Repository layout

```text
flake.nix                  Flake inputs and named system outputs
Makefile                   Check, build, activate, and verify commands
hosts/darwin/              One entry point per Mac installation
lib/                       Constructors shared by system outputs
modules/darwin/            Small, reusable nix-darwin configuration modules
packages/                  Package collections grouped by purpose
profiles/darwin/           Roles composed from reusable modules
shells/                    Development shell configurations
themes/                    Shared application theme presets
users/                     User identity and user-specific system settings
```

To add another Mac, create `hosts/darwin/<host>/default.nix` and add a matching
`darwinConfigurations.<host>` call in `flake.nix`. Put settings shared by
multiple Macs in `modules/darwin/`, then compose them into a profile rather than
copying them between hosts.

Each user directory owns its hardcoded identity and platform modules. For
example, `users/themanofrod/default.nix` declares the account name and points to
that user's nix-darwin module. Other parts of the configuration consume this
user object without repeating the username.

## Repository skills

Codex skills live in `.agents/skills/`. The nix-darwin configuration also installs
them under `/etc/codex/skills/`, making them available in every project after
`make` activates the configuration. Personal skills remain untouched. New skill
directories containing `SKILL.md` are included automatically on the next rebuild.
Restart Codex if the installed skills do not appear.

Available skills:

- `nix-add-flake`: introduce a project flake and development shell.
- `nix-shell-missing-package`: run a one-off missing tool.
- `direnv-allow`: review and authorize `.envrc`.
- `nix-rebuild-shell`: reload an existing development environment.
- `nix-add-shell-package`: add a persistent project tool.
- `nix-update-inputs`: update selected lock-file dependencies.
- `nix-validate-config`: check and build without activating the system.

Each skill links to official documentation, including the
[NixOS manual](https://nixos.org/manual/nixos/stable/) for system configuration
and the Nix, Nixpkgs, and direnv references for development environments.
