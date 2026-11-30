#!/bin/sh
# Each tool loads only the files inside its plugin's folder, so every plugin in
# plugins/ carries copies of its skills and the license. skills/ is the source:
# edit there and stage the change; the pre-commit hook then runs this script.
set -eu
cd "$(git rev-parse --show-toplevel)"

sync() {
  plugin=plugins/$1
  shift
  rm -rf "$plugin/skills"
  for skill in "$@"; do
    # Copies the staged version, so a commit's plugin copies match the source it
    # commits, and local caches and unstaged edits stay out.
    git ls-files --stage "skills/$skill" | while read -r mode _ _ file; do
      # agents/openai.yaml is Codex's display metadata; other tools ignore it.
      case "$plugin:$file" in plugins/codex:*) ;; */agents/openai.yaml) continue ;; esac
      mkdir -p "$plugin/$(dirname "$file")"
      git show ":$file" > "$plugin/$file"
      if [ "$mode" = 100755 ]; then chmod +x "$plugin/$file"; fi
    done
  done
  git show :LICENSE > "$plugin/LICENSE"
}

# Only heydeer-review ships as a plugin: Anthropic's directory accepts no scripts
# from unverified publishers, and ci-audit needs one. ci-audit installs with npx.
sync claude heydeer-review
sync codex heydeer-review
sync cursor heydeer-review
sync antigravity heydeer-review
