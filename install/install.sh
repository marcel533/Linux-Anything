#!/bin/sh
# Installs the linux-anything skill into the AI tools you pick.
set -eu
src="$(cd "$(dirname "$0")" && pwd)"

# name|commands|config folder|skills folder (paths relative to $HOME)
tools='Claude Code|claude|.claude|.claude/skills
OpenCode|opencode|.config/opencode|.config/opencode/skills
Freebuff / Codebuff|freebuff codebuff|.config/manicode|.agents/skills
Codex (GPT)|codex|.codex|.agents/skills
Gemini CLI|gemini|.gemini|.gemini/skills
Cursor|cursor cursor-agent|.cursor|.cursor/skills
GitHub Copilot CLI|copilot|.copilot|.copilot/skills'

found=''
n=0
while IFS='|' read -r name cmds conf dest; do
    hit=''
    for c in $cmds; do
        if command -v "$c" >/dev/null 2>&1; then hit=1; fi
    done
    if [ -d "$HOME/$conf" ]; then hit=1; fi
    if [ -n "$hit" ]; then
        n=$((n + 1))
        found="$found$n|$name|$dest
"
    fi
done <<EOF
$tools
EOF

if [ "$n" -eq 0 ]; then
    echo "No supported AI tool found. For other AIs, use PROMPT.md."
    exit 1
fi

echo "AI tools found on this system:"
printf '%s' "$found" | while IFS='|' read -r i name dest; do
    echo "  $i) $name"
done
printf 'Numbers (e.g. 1 3), a = all, q = quit: '
read -r answer || answer=q

case "$answer" in
    q|Q|'') echo "Nothing installed."; exit 0 ;;
    a|A) answer="$(printf '%s' "$found" | cut -d'|' -f1 | tr '\n' ' ')" ;;
esac
answer="$(printf '%s' "$answer" | tr ',' ' ')"

set -f
for pick in $answer; do
    line="$(printf '%s' "$found" | awk -F'|' -v p="$pick" '$1 == p')"
    if [ -z "$line" ]; then
        echo "Skipped unknown choice: $pick"
        continue
    fi
    name="$(echo "$line" | cut -d'|' -f2)"
    target="$HOME/$(echo "$line" | cut -d'|' -f3)/linux-anything"
    mkdir -p "$target"
    cp -R "$src/SKILL.md" "$src/references" "$target/"
    echo "$name: installed to $target"
done
