#!/usr/bin/env bash
# skill-path.sh <name>   print the SKILL.md path(s) for a skill
# skill-path.sh --check  confirm every skill in SKILLS.md exists for both tools
here="$(cd "$(dirname "$0")" && pwd)"
app="$HOME/Library/Application Support/Claude/local-agent-mode-sessions"
claude_roots=("$HOME/.claude/skills" "$HOME/.claude/plugins/cache" "$app")
codex_roots=("$HOME/.agents/skills" "$HOME/.codex/plugins/cache")

find_skill() { # name, roots...
  local name="$1"; shift
  find -L "$@" -path "*/$name/SKILL.md" 2>/dev/null | sort | tail -n 1
}

if [ "$1" = "--check" ]; then
  missing=0
  for s in $(sed -n '/^## Always on/,/^## Adding/p' "$here/SKILLS.md" | grep '^|' | grep -oE '`[a-z-]+`' | tr -d '`' | sort -u); do
    c=ok; x=ok
    [ -n "$(find_skill "$s" "${claude_roots[@]}")" ] || { c=MISSING; missing=1; }
    [ -n "$(find_skill "$s" "${codex_roots[@]}")" ] || { x=MISSING; missing=1; }
    printf '%-45s claude:%-8s codex:%s\n' "$s" "$c" "$x"
  done
  exit $missing
fi

[ -n "$1" ] || { sed -n '2,3p' "$0"; exit 2; }
c="$(find_skill "$1" "${claude_roots[@]}")"; x="$(find_skill "$1" "${codex_roots[@]}")"
[ -n "$c$x" ] || { echo "not found: $1" >&2; exit 1; }
echo "claude: ${c:-none}"; echo "codex:  ${x:-none}"
