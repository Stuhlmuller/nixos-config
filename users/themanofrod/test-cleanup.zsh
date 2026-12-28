set -eu
runner="${0:A:h}/dev-cache-cleanup.zsh"
fixture=$(mktemp -d)
trap 'rm -rf -- "$fixture"' EXIT
export HOME="${fixture:A}"
cd "$HOME"

targets=(go/pkg/mod Library/Caches/{go-build/ab,ms-playwright/chromium-1208,terragrunt}
  .cache/{uv,pre-commit/repo12345678,puppeteer/chrome,terragrunt} .qlty/cache/tools)
for dir in "$targets[@]"; do
  mkdir -p "$dir"
  touch "$dir/remove"
done
touch .cache/pre-commit/{db.db,patch123} .qlty/cache/user.yaml

# Simulate the process list so builds on the host cannot affect the fixture.
run_cleanup() (
  pgrep() { print -r -- "$process" | grep -Eq -- "$4"; }
  source "$runner"
)

process=/opt/homebrew/bin/go
if run_cleanup; then exit 1; fi
[[ -e go/pkg/mod/remove && ! -e .cache/uv/remove ]]
process="/bin/zsh -c du -sk .cache/uv .cache/pre-commit"
mkdir -p .cache/uv
touch .cache/uv/remove
repeat 2; do
  run_cleanup
  for dir in "$targets[@]"; do
    [[ ! -e "$dir/remove" ]]
  done
  [[ ! -e .cache/pre-commit/db.db && -f .cache/pre-commit/patch123 && -f .qlty/cache/user.yaml ]]
done

mkdir -p other/tools
mv .qlty/cache .qlty/old
ln -s "$HOME/other" .qlty/cache
if run_cleanup; then exit 1; fi
[[ -d other/tools ]]
