# load-agents

Setup components for AI coding agents, applied with [mise](https://mise.jdx.dev) (tested with 2026.12.10). Each component is a folder with one `mise.<component>.toml`, so you can use one without the other.

| Component | What it does | Platforms |
|---|---|---|
| [agents](agents/) | Installs Claude Code, Codex and OpenCode with mise, and turns off their self-updaters | linux-x64, linux-arm64, windows-x64 |
| [t3](t3/) | Installs the T3 Code CLI from GitHub releases | linux-x64, linux-arm64, windows-x64 |

No logins, API keys, auth files or model settings are managed here.

## Use one component alone

```sh
mkdir -p ~/.config/mise/conf.d
cp -r agents ~/.config/mise/conf.d/agents          # or t3
```

Add the component name to `env` in `~/.config/mise/miserc.local.toml`, then preview and apply:

```toml
env = ["agents"]
```

```sh
mise bootstrap --dry-run
mise bootstrap
```

Each component README lists what it changes by hand, how to check it and how to remove it.

## Checks

`.github/workflows/check.yml` parses every TOML and JSON file, runs `mise bootstrap --dry-run` per component in a temporary home on Ubuntu and Windows, and installs both components for real on Ubuntu and runs each `--version`.

## License

[MIT](LICENSE)
