#!/bin/sh
# Installs the linux-anything skill for AI coding tools.
set -eu
src="$(cd "$(dirname "$0")" && pwd)/install/anything"
for base in "$HOME/.agents/skills" "$HOME/.claude/skills"; do
    mkdir -p "$base/linux-anything"
    cp -R "$src/." "$base/linux-anything/"
    echo "Installed to $base/linux-anything"
done
