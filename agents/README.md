# agents

Installs Claude Code, Codex and OpenCode with mise and turns off their self-updaters, so `mise upgrade` is the only thing that changes a version. A self-updater replaces the binary under mise's install folder, and mise's recorded version then no longer matches.

Platforms: linux-x64, linux-arm64, windows-x64. Prerequisite: mise. It needs no Node, because all three come as release binaries (registry entries `claude`, `codex`, `opencode`).

Not managed: logins, API keys, auth files, model settings, MCP servers and skills.

## What it changes

| Tool | Setting | Where | Why there |
|---|---|---|---|
| Claude Code | `"env": {"DISABLE_AUTOUPDATER": "1"}` | `~/.claude/settings.json` | The documented place. Claude Code reads it on every start, including from services and shells where mise is not activated. `claude update` still works by hand. |
| Codex | `check_for_update_on_startup = false` | `~/.codex/config.toml` | The documented key. |
| OpenCode | `"update": "disable"` | `~/.config/opencode/opencode.json` | Global config key of OpenCode 2. The older `autoupdate: false` still works, but the new key is the documented one. `OPENCODE_DISABLE_AUTOUPDATE=1` also works, but only where something sets it. |

Each file is edited with a mise merge entry, which owns only these keys. Other keys and comments, including state the tools write themselves, stay as they are. A missing file is created. Keys are never removed, so removing the component leaves them in place.

## Stable paths (Linux)

A hook links `~/.local/bin/claude`, `codex` and `opencode` to the real binaries through mise's `latest` install link, which mise moves on every upgrade. A service or app that starts an agent by path, such as a T3 Code server, then always runs the version mise manages, and a daily `mise upgrade` keeps it current. The links skip mise's shims on purpose: Claude Code runs its own binary under other names for its bundled `ugrep` and `bfs`, and a shim rejects a name it does not know. An existing symlink is replaced, for example the one Claude Code's native installer makes. A regular file is left alone with a warning.

## Stable paths (Windows)

A hook puts `installs\claude\latest`, `installs\codex\latest\bin` and `installs\opencode\latest` under `%LOCALAPPDATA%\mise` at the front of the user PATH. `latest` is a junction that mise moves on every upgrade, so apps started after the change find the managed versions first. The hook adds directories, not links to the programs: Windows reports a linked program's path as the link, and Codex looks for its helper programs next to that path. A native `claude.exe` in `~\.local\bin` comes later on PATH; remove it once the managed copy works.

## Install by hand

```sh
mise use -g claude codex opencode
```

Then add the three settings above yourself.

## Install with mise

See the [top-level README](../README.md#use-one-component-alone). `mise bootstrap --dry-run` lists the three edits and the tool installs.

## Check

```sh
claude --version
codex --version
opencode --version
mise bootstrap status --missing
claude doctor        # Auto-updates line should read disabled
```

## Remove

```sh
mise bootstrap unapply agents --dry-run   # preview, then run without --dry-run
mise unuse -g claude codex opencode
```

Merged keys stay. Delete them from the three files by hand if you want the updaters back.

## Notes

- Codex prints a helper-binary warning when `CODEX_HOME` is under a system temporary folder. That only happens in throwaway test homes.
- Claude Code's `DISABLE_UPDATES=1` also blocks `claude update`. This component leaves manual updates available.
