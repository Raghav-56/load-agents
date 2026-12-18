#!/bin/sh
# Give Claude Code, Codex and OpenCode one stable path each in ~/.local/bin,
# pointing at mise's shims. Services and apps that start an agent by path (for
# example a T3 Code server) then always run the version mise manages.
# A symlink there is replaced; a regular file is left alone with a warning.
set -eu
shims="${MISE_DATA_DIR:-${XDG_DATA_HOME:-$HOME/.local/share}/mise}/shims"
bin="$HOME/.local/bin"
mkdir -p "$bin"
for tool in claude codex opencode; do
    link="$bin/$tool"
    if [ -e "$link" ] && [ ! -L "$link" ]; then
        echo "agents: $link is a regular file; left alone" >&2
        continue
    fi
    if [ "$(readlink "$link" 2>/dev/null || true)" != "$shims/$tool" ]; then
        ln -sfn "$shims/$tool" "$link"
        echo "agents: $link -> $shims/$tool"
    fi
done
