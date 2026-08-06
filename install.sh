#!/usr/bin/env bash
# Install the cheese method: four skills, two agents, and the cheese-lint gate.
#
#   ./install.sh                    # refuses to overwrite anything that exists
#   FORCE=1 ./install.sh            # overwrite, after printing what it replaces
#   SKILLS_DIR=~/.codex/skills ./install.sh
#
# Refusing by default is deliberate: a skill directory you already have is work
# you already did, and silently replacing it is exactly the kind of unannounced
# side effect this method exists to catch.
set -euo pipefail

here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
skills_dir="${SKILLS_DIR:-$HOME/.claude/skills}"
agents_dir="${AGENTS_DIR:-$HOME/.claude/agents}"
bin_dir="${BIN_DIR:-$HOME/.local/bin}"
force="${FORCE:-0}"

conflicts=()
for d in "$here"/skills/*/; do
  [ -e "$skills_dir/$(basename "$d")" ] && conflicts+=("$skills_dir/$(basename "$d")")
done
for f in "$here"/agents/*.md; do
  [ -e "$agents_dir/$(basename "$f")" ] && conflicts+=("$agents_dir/$(basename "$f")")
done
[ -e "$bin_dir/cheese-lint" ] && conflicts+=("$bin_dir/cheese-lint")

if [ ${#conflicts[@]} -gt 0 ]; then
  printf 'already exists:\n'
  printf '  %s\n' "${conflicts[@]}"
  if [ "$force" != "1" ]; then
    printf '\nnothing was changed. Re-run with FORCE=1 to replace these.\n'
    exit 1
  fi
  printf '\nFORCE=1 — replacing the above.\n\n'
fi

mkdir -p "$skills_dir" "$agents_dir" "$bin_dir"
cp -r "$here"/skills/* "$skills_dir"/
cp "$here"/agents/*.md "$agents_dir"/
install -m 0755 "$here"/cheese-lint "$bin_dir"/cheese-lint

echo "skills  -> $skills_dir/{cheese,cheese-attack,find-causal-floor,design-from-invariants}"
echo "agents  -> $agents_dir/{cheese-analyst,cheese-attacker}.md"
echo "cheese-lint -> $bin_dir/cheese-lint"

command -v cheese-lint >/dev/null 2>&1 ||
  echo "note: $bin_dir is not on your PATH; run it as $bin_dir/cheese-lint or add the dir."
echo "restart your harness so it picks up the new skills and agents."
