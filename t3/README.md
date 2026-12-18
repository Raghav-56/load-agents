# t3

Installs the [T3 Code](https://github.com/pingdotgg/t3code) command line tool (`t3`) from its GitHub releases with mise's `github:` backend.

Platforms: linux-x64, linux-arm64, windows-x64. Prerequisite: mise. The binary is self-contained, with no Node needed.

## Why `github:` and `matching`

mise's registry has no `t3` entry. Each release carries the CLI archives (`t3-<version>-linux-x64.tar.gz`, `-linux-arm64.tar.gz`, `-win32-x64.zip`) next to desktop installers (`T3-Code-*.deb`, `.exe`, `.AppImage`, `.dmg`). `matching = "t3-"` keeps only the CLI archives, and mise picks the one for the platform. `mise lock --platform linux-x64,linux-arm64,windows-x64` resolves to those three assets.

The npm package `t3` also exists (it needs Node), so use `npm:t3` instead if the GitHub backend stops working.

## T3 manages its own service

mise installs and upgrades the binary only. This component never starts, stops or restarts a T3 server. Run these yourself:

- `t3 service` sets up the background service.
- `t3 up` starts the server.

Upgrading with mise does not restart a running server, so restart it when it suits you. Back up T3's data first if you plan to go back to an older version, because the database may not be compatible.

Keep T3's own update paths off while mise owns the version:

- Do not run `t3 update` or the T3 installer.
- Leave the setting "Automatically update provider CLIs" off. Otherwise T3 may update Claude Code, Codex or OpenCode behind mise's back.

## Install by hand

```sh
mise use -g "github:pingdotgg/t3code[matching=t3-]"
```

## Install with mise

See the [top-level README](../README.md#use-one-component-alone).

## Check

```sh
t3 --version
mise bootstrap status --missing
```

## Remove

```sh
mise unuse -g github:pingdotgg/t3code
```

Stop the T3 service first with T3's own commands. Its data in `~/.t3` is not touched.
