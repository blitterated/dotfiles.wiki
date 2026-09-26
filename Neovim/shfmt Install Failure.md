### shfmt Install Failure

Tried to install from scratch using `mise upgrade`.

```sh
mise upgrade
```

```text
mise WARN  go may be required but was not found.

To use go packages with mise, you need to install Go first:
mise use go@latest

Or install Go via https://go.dev/dl/

mise WARN  Failed to install, trying again without added 'v' prefix
✗ go:mvdan.cc/sh/v3/cmd/shfmt@3.14.1  99ms · failed: failed to execute command: go install -mod=readonly mvdan.cc/sh/v3/cmd/shfmt@3.14.1
✗ installed 1 tool · 1 failed in 4.1s: node@24.15.0

mise ERROR Failed to install go:mvdan.cc/sh/v3/cmd/shfmt@latest: failed to execute command: go install -mod=readonly mvdan.cc/sh/v3/cmd/shfmt@3.14.1: No such file or directory (os error 2)
mise ERROR Version: 2026.9.13 macos-arm64 (2026-09-24)
mise ERROR Run with --verbose or MISE_VERBOSE=1 for more information
```

Installed go package discretely.

```sh
mise use go
```

```text
mise ~/.config/mise/config.toml tools: go@1.27.1
```

Got this while trying to test the `go` command.

```sh
mise x -- go version
```

```text
mise WARN  paranoid in non-global config /Users/pete/.config/mise/config.toml is ignored for security reasons
mise WARN  yes in non-global config /Users/pete/.config/mise/config.toml is ignored for security reasons
go:mvdan.cc/sh/v3/cmd/shfmt@3.14.1 go: downloading mvdan.cc/sh/v3 v3.14.1
go:mvdan.cc/sh/v3/cmd/shfmt@3.14.1 go: downloading github.com/google/renameio/v2 v2.0.2
go:mvdan.cc/sh/v3/cmd/shfmt@3.14.1 go: downloading github.com/rogpeppe/go-internal v1.15.0
go:mvdan.cc/sh/v3/cmd/shfmt@3.14.1 go: downloading golang.org/x/term v0.45.0
go:mvdan.cc/sh/v3/cmd/shfmt@3.14.1 go: downloading mvdan.cc/editorconfig v0.3.0
go:mvdan.cc/sh/v3/cmd/shfmt@3.14.1 go: downloading golang.org/x/sys v0.47.0
✓ installed 1 tool in 9.4s: go:mvdan.cc/sh/v3/cmd/shfmt@3.14.1
mise WARN  paranoid in non-global config /Users/pete/.config/mise/config.toml is ignored for security reasons
mise WARN  yes in non-global config /Users/pete/.config/mise/config.toml is ignored for security reasons
flag provided but not defined: -version
Go is a tool for managing Go source code.o

go version go1.27.1 darwin/arm64
```

