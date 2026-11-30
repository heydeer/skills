#!/bin/sh
# Each tool loads only the files inside its plugin's folder, so every plugin in
# plugins/ carries copies of its skills and the license. skills/ is the source:
# edit there, then run this script (the pre-commit hook runs it for you).
set -eu
cd "$(git rev-parse --show-toplevel)"

sync() {
  plugin=plugins/$1
  shift
  rm -rf "$plugin/skills"
  for skill in "$@"; do
    # Tracked files only, so local caches and editor files stay out.
    git ls-files "skills/$skill" | while read -r file; do
      [ -f "$file" ] || continue
      # agents/openai.yaml is Codex's display metadata; other tools ignore it.
      case "$plugin:$file" in plugins/codex:*) ;; */agents/openai.yaml) continue ;; esac
      mkdir -p "$plugin/$(dirname "$file")"
      cp -p "$file" "$plugin/$file"
    done
  done
  cp -p LICENSE "$plugin/LICENSE"
}

# Only heydeer-review ships as a plugin: Anthropic's directory accepts no scripts
# from unverified publishers, and ci-audit needs one. ci-audit installs with npx.
sync claude heydeer-review
sync codex heydeer-review
sync cursor heydeer-review
sync antigravity heydeer-review
