#!/usr/bin/env bash
# Install the ED method skills and the ed-lint gate.
#   SKILLS_DIR=~/.codex/skills ./install.sh    # any harness that reads SKILL.md
set -euo pipefail

here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
skills_dir="${SKILLS_DIR:-$HOME/.claude/skills}"
bin_dir="${BIN_DIR:-$HOME/.local/bin}"

mkdir -p "$skills_dir" "$bin_dir"
cp -r "$here"/skills/* "$skills_dir"/
install -m 0755 "$here"/ed-lint "$bin_dir"/ed-lint

echo "skills  -> $skills_dir/{ed-method,ed-attack,find-causal-floor,design-from-invariants}"
echo "ed-lint -> $bin_dir/ed-lint"

if ! command -v ed-lint >/dev/null 2>&1; then
  echo "note: $bin_dir is not on your PATH; run it as $bin_dir/ed-lint or add the dir."
fi
echo "restart your harness so it picks up the new skills."
