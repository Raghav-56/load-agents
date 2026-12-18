#!/bin/sh
# Give Claude Code, Codex and OpenCode one stable path each in ~/.local/bin.
# Services and apps that start an agent by path (for example a T3 Code server)
# then always run the version mise manages.
#
# Each link points at the real binary through mise's `latest` install link,
# which mise moves on every upgrade. Not at a shim: a shim decides what to run
# from the name it was called by, and Claude Code runs its own binary under
# other names (its bundled ugrep and bfs), which a shim rejects.
#
# Runs after dotfiles, before tools are installed, so a new link may dangle
# until `mise install` finishes. A symlink there is replaced; a regular file is
# left alone with a warning.
set -eu
installs="${MISE_DATA_DIR:-${XDG_DATA_HOME:-$HOME/.local/share}/mise}/installs"
bin="$HOME/.local/bin"
mkdir -p "$bin"
for entry in claude:claude/latest/claude codex:codex/latest/bin/codex opencode:opencode/latest/opencode; do
    tool=${entry%%:*}
    target="$installs/${entry#*:}"
    link="$bin/$tool"
    if [ -e "$link" ] && [ ! -L "$link" ]; then
        echo "agents: $link is a regular file; left alone" >&2
        continue
    fi
    if [ "$(readlink "$link" 2>/dev/null || true)" != "$target" ]; then
        ln -sfn "$target" "$link"
        echo "agents: $link -> $target"
    fi
done
