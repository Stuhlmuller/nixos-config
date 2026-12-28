[[ -n "$HOME" && "$HOME" != / && -d "$HOME" ]] || exit 1
cd "$HOME" || exit 1

# Skip a cache group if its tools are running or a path redirects outside the cache.
clean_group() {
  local pattern=$1 dir
  shift
  if pgrep -U "$UID" -f "$pattern" >/dev/null; then
    print -u2 "Skipping active cache group: $pattern"
    return 1
  elif (( $? != 1 )); then
    return 1
  fi
  for dir in "$@"; do
    [[ ${dir:A} == ${dir:a} ]] || return 1
  done
  case $1 in
    go/pkg/mod)
      GOCACHE="$HOME/Library/Caches/go-build" GOMODCACHE="$HOME/go/pkg/mod" go clean -cache -modcache ;;
    .cache/uv)
      uv cache clean --cache-dir "$HOME/.cache/uv" ;;
    .cache/pre-commit)
      # Keep saved patches that a full reset would delete.
      rm -rf -- .cache/pre-commit/db.db .cache/pre-commit/repo????????(N/) ;;
    *)
      rm -rf -- "$@" ;;
  esac
}

result=0
clean_group '^([^ ]*/)?(go|gofmt|gopls)( |$)' go/pkg/mod Library/Caches/go-build || result=1
clean_group '^([^ ]*/)?uv(x)?( |$)' .cache/uv || result=1
clean_group '^([^ ]*/)?(python[0-9.]* (-m |[^ ]*/)?)?pre[-_]commit( |$)' .cache/pre-commit || result=1
clean_group '^([^ ]*/)?qlty( |$)' .qlty/cache/{repos,sources,tools} || result=1
clean_group '^([^ ]*/)?(terragrunt|terraform|tofu)( |$)' Library/Caches/terragrunt .cache/terragrunt || result=1
clean_group '^[^ ]*/(ms-playwright|puppeteer)/' \
  Library/Caches/ms-playwright/{chromium,chromium_headless_shell,firefox,webkit,ffmpeg}-<->(N/) \
  .cache/puppeteer/{chrome,chrome-headless-shell,firefox} || result=1
exit "$result"
