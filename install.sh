#!/usr/bin/env bash
set -euo pipefail

CONFIG_DIR="${OPENCODE_CONFIG_DIR:-$HOME/.config/opencode}"
REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
FORCE=0
PLUGINS=0

for arg in "$@"; do
  case "$arg" in
    --force) FORCE=1 ;;
    --with-plugins) PLUGINS=1 ;;
    *) echo "usage: $0 [--force] [--with-plugins]" >&2; exit 2 ;;
  esac
done

copy_agents_or_commands() {
  local name="$1"
  mkdir -p "$CONFIG_DIR/$name"
  for file in "$REPO/opencode/$name"/*.md; do
    [ -e "$file" ] || continue
    local dest="$CONFIG_DIR/$name/$(basename "$file")"
    if [ -e "$dest" ] && [ "$FORCE" -eq 0 ]; then
      echo "skip  $dest"
    else
      cp "$file" "$dest"
      echo "copy  $dest"
    fi
  done
}

copy_agents_or_commands agents
copy_agents_or_commands commands

for dir in "$REPO/opencode/skills"/*/; do
  [ -d "$dir" ] || continue
  local_name="$(basename "$dir")"
  dest="$CONFIG_DIR/skills/$local_name"
  if [ -e "$dest" ] && [ "$FORCE" -eq 0 ]; then
    echo "skip  $dest"
  else
    mkdir -p "$dest"
    cp -R "$dir/." "$dest/"
    echo "copy  $dest"
  fi
done

if [ "$PLUGINS" -eq 1 ]; then
  opencode plugin add @dietrichgebert/ponytail
  opencode plugin add @tarquinen/opencode-dcp@latest
  opencode plugin add cc-safety-net@latest
fi

echo
echo "Done. Edit the model lines in $CONFIG_DIR/agents/* before using the agents, then run: opencode reload"
