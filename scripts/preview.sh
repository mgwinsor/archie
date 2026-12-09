#!/bin/sh
set -eu

if ! command -v hugo >/dev/null 2>&1; then
  printf '%s\n' 'Hugo is required. Install it from https://gohugo.io/installation/.' >&2
  exit 1
fi

repo_dir=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd -P)

exec hugo server \
  --source "$repo_dir/exampleSite" \
  --themesDir "$(dirname -- "$repo_dir")" \
  --theme "$(basename -- "$repo_dir")" \
  --renderToMemory \
  --noBuildLock \
  "$@"
