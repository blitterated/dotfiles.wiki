# Undo First LSP Installation Attempt

For Neovim 0.12 and vim.pack, I installed LSPs into mise's global config and installs directories on the first try
This was before I figured out a way to isolate a mise config for Neovim.


## Determine mise's and NodeJS' configured directories

We can pull mise's information out using `mise doctor` and `jq`.

```sh
mise doctor --json | jq -r '.dirs'
```

```json
{
  "cache": "/Users/blitterated/Library/Caches/mise",
  "config": "/Users/blitterated/.config/mise",
  "data": "/Users/blitterated/.local/share/mise",
  "shims": "/Users/blitterated/.local/share/mise/shims",
  "state": "/Users/blitterated/.local/state/mise"
}
```

Next, we can get the install path to NodeJS installed by mise.

```sh
mise x node -- npm config get prefix
```

```text
/Users/blitterated/.local/share/mise/installs/node/24.15.0
```

Then we can get the path where mise's NodeJS' `npm` installs packages.

```sh
mise x node -- npm list -g --depth=0 | head -1
```

```text
/Users/blitterated/.local/share/mise/installs/node/24.15.0/lib
```


Now we can observe file and folder contents as we uninstall tools.

We're mainly interested in:

| File / Folder            | Path                                                      | Shell Path Query                                 |
| ------------------------ | --------------------------------------------------------- | ------------------------------------------------ |
| mise Global Config       | `/Users/blitterated/.config/mise/config.toml`             | `mise doctor --json | jq -r '.dirs["config"]'`   |
| Tool Installation Folder | `/Users/blitterated/.local/share/mise/installs`           | `mise doctor --json | jq -r '.dirs["data"]'`     |
| npm Package Folder       | `/Users/blitterated/.local/share/mise/installs/node/24.15.0/lib` | `mise x node -- npm list -g --depth=0 | head -1` |


## Configuration State Before Tool Removal

### mise config file

```sh
bat "${HOME}/.config/mise/config.toml"
```

```toml
[tools]
"aqua:LuaLS/lua-language-server" = "latest"
"aqua:koalaman/shellcheck" = "latest"
"go:mvdan.cc/sh/v3/cmd/shfmt" = "latest"
node = "24.15.0"

[tool_alias]
lua_ls = "aqua:LuaLS/lua-language-server"

[settings]
...
```


### mise Tool Installation Directory

```sh
ls -1 "${HOME}/.local/share/mise/installs"
```

```text
aqua-koalaman-shellcheck
aqua-lua-ls-lua-language-server
go-mvdan-cc-sh-v3-cmd-shfmt
lua-language-server
lua-ls
node
npm-bash-language-server
shellcheck
shfmt
.mise-installs.toml
```

### .mise-installs.toml

```sh
bat -p "${HOME}/.local/share/mise/installs/.mise-installs.toml"
```

```toml
[aqua-koalaman-shellcheck]
short = "aqua:koalaman/shellcheck"
full = "aqua:koalaman/shellcheck"
explicit_backend = true

[aqua-lua-ls-lua-language-server]
short = "aqua:LuaLS/lua-language-server"
full = "aqua:LuaLS/lua-language-server"
explicit_backend = true

[go-mvdan-cc-sh-v3-cmd-shfmt]
short = "go:mvdan.cc/sh/v3/cmd/shfmt"
full = "go:mvdan.cc/sh/v3/cmd/shfmt"
explicit_backend = true

[lua-language-server]
short = "lua-language-server"
full = "aqua:LuaLS/lua-language-server"
explicit_backend = false

[lua-ls]
short = "lua_ls"
full = "aqua:LuaLS/lua-language-server"
explicit_backend = false

[node]
short = "node"
full = "core:node"
explicit_backend = true

[npm-bash-language-server]
short = "npm:bash-language-server"
full = "npm:bash-language-server"
explicit_backend = true

[shellcheck]
short = "shellcheck"
full = "aqua:koalaman/shellcheck"
explicit_backend = false

[shfmt]
short = "shfmt"
full = "aqua:mvdan/sh"
explicit_backend = false
```


### mise's npm packages

```sh
mise x node -- npm list -g --depth=0
```

```text
/Users/blitterated/.local/share/mise/installs/node/24.15.0/lib
├── awk-language-server@0.10.6
├── bash-language-server@5.6.0
├── corepack@0.34.6
├── npm@11.13.0
├── prettier-plugin-awk@0.4.0
└── prettier@3.8.3
```


## Ordering of Tool Removal

1. AWK
   1. prettier-plugin-awk
   1. prettier
   1. awk-language-server
1. Bash
   1. shellcheck
   1. shfmt
   1. bash-language-server
1. Lua
   1. lua-language-server

We're going to leave NodeJS installed in mise's global environment.


## Uninstallation commands


| Lang | Type | Name                 | Uninstall Command                                      |
| ---- | ---- | -------------------- | ------------------------------------------------------ |
| AWK  | Dep  | prettier-plugin-awk  | `mise x node -- npm uninstall -g prettier-plugin-awk`  |
| AWK  | Dep  | prettier             | `mise x node -- npm uninstall -g prettier`             |
| AWK  | LSP  | awk-language-server  | `mise x node -- npm uninstall -g awk-language-server`  |
| Bash | Dep  | shellcheck           | `mise use -g aqua:koalaman/shellcheck`                 |
| Bash | Dep  | shfmt                | `mise use -g go:mvdan.cc/sh/v3/cmd/shfmt`              |
| Bash | LSP  | bash-language-server | `mise x node -- npm uninstall -g bash-language-server` |
| Lua  | LSP  | lua-language-server  | `mise use -g aqua:LuaLS/lua-language-server`           |


## Uninstall global LSP related packages installed using npm.

I naively installed these packages using the NodeJS instance installed by mise.
I should have used the npm backend that mise supplies us instead.

### Package Snapshot

First, make note of what's currently installed by npm.

```sh
mise x node -- npm list -g --depth=0
```

```text
/Users/blitterated/.local/share/mise/installs/node/24.15.0/lib
├── awk-language-server@0.10.6
├── bash-language-server@5.6.0
├── corepack@0.34.6
├── npm@11.13.0
├── prettier-plugin-awk@0.4.0
└── prettier@3.8.3
```


### Delete npm packages

```sh
mise x node -- npm uninstall -g prettier-plugin-awk
```

```text
removed 8 packages in 116ms
```

```sh
mise x node -- npm uninstall -g prettier
```

```text
removed 1 package in 94ms
```

```sh
mise x node -- npm uninstall -g awk-language-server
```

```text
removed 13 packages in 119ms
```

```sh
mise x node -- npm uninstall -g bash-language-server
```

```text
removed 40 packages in 165ms
```


### Confirm Uninstallation

Finally, double check what's currently installed by npm against the previous snapshot.

```sh
mise x node -- npm list -g --depth=0
```

```text
/Users/blitterated/.local/share/mise/installs/node/24.15.0/lib
├── corepack@0.34.6
└── npm@11.13.0
```


## Uninstall global LSP related packages installed using mise backends.

### Package Snapshot

First, make note of what's currently installed by mise.

```sh
mise ls
```

```text
Tool                            Version  Source                      Requested
aqua:LuaLS/lua-language-server  3.18.1   ~/.config/mise/config.toml  latest
aqua:koalaman/shellcheck        0.11.0   ~/.config/mise/config.toml  latest
go:mvdan.cc/sh/v3/cmd/shfmt     3.13.1   ~/.config/mise/config.toml  latest
lua-language-server             3.18.1
node                            24.15.0  ~/.config/mise/config.toml  24.15.0
npm:bash-language-server        5.6.0
shellcheck                      0.11.0
shfmt                           3.13.1
```

Huh, that looks weird. Looks like there's some aliases in there.
But why is `mise ls` returning `npm:bash-language-server`? That was installed by npm.

__TODO:__ Why does `mise ls` return `npm:bash-language-server`?

Here's a way to show mise tools installed only in the global mise config:

```sh
mise ls -g
```

```text
Tool                            Version  Source                      Requested
aqua:LuaLS/lua-language-server  3.18.1   ~/.config/mise/config.toml  latest
aqua:koalaman/shellcheck        0.11.0   ~/.config/mise/config.toml  latest
go:mvdan.cc/sh/v3/cmd/shfmt     3.13.1   ~/.config/mise/config.toml  latest
node                            24.15.0  ~/.config/mise/config.toml  24.15.0
```


### Uninstall mise managed LSP tools:

Do this in a directory with no other mise config file in itself or its children.

```sh
mise unuse -g aqua:koalaman/shellcheck
```

```text
mise removed: koalaman/shellcheck from ~/.config/mise/config.toml
```

```sh
mise unuse -g go:mvdan.cc/sh/v3/cmd/shfmt
```

```text
mise removed: mvdan.cc/sh/v3/cmd/shfmt from ~/.config/mise/config.toml
```

```sh
mise unuse -g aqua:LuaLS/lua-language-server
```

```text
mise removed: LuaLS/lua-language-server from ~/.config/mise/config.toml
```


### Confirm Uninstallation

Finally, double check what's currently installed by mise against the previous snapshot.

```sh
mise ls -g
```

```text
Tool  Version  Source                      Requested
node  24.15.0  ~/.config/mise/config.toml  24.15.0
```


## Ha Ha! Joke's on you! They're still installed

I tried running `lua_ls` with mise, and it still worked.

I cleaned out mise's global `installs`, `downloads`, and `shims` directories by hand.

1. The `installs` directory

   ```sh
   # Jump into global mise tool installation directory.
   cd ~/.local/share/mise/installs

   # Delete the actual installs.
   rm -rf aqua-koalaman-shellcheck
   rm -rf aqua-lua-ls-lua-language-server
   rm -rf go-mvdan-cc-sh-v3-cmd-shfmt
   rm -rf lua-language-server
   rm -rf lua-ls
   rm -rf npm-bash-language-server
   rm -rf ruby
   rm -rf shellcheck
   rm -rf shfmt
   ```

1. The `installs/.mise-installs.toml` file

   I opened the `installs/.mise-installs.toml` file in Neovim and deleted all sections except for NodeJS.

   ```sh
   nvim ~/.local/share/mise/installs/.mise-installs.toml
   ```

   The remaining NodeJS section:

   ```toml
   [node]
   short = "node"
   full = "core:node"
   explicit_backend = true
   ```

   List of deleted sections:

   ```toml
   [aqua-koalaman-shellcheck]
   short = "aqua:koalaman/shellcheck"
   full = "aqua:koalaman/shellcheck"
   explicit_backend = true

   [aqua-lua-ls-lua-language-server]
   short = "aqua:LuaLS/lua-language-server"
   full = "aqua:LuaLS/lua-language-server"
   explicit_backend = true

   [go-mvdan-cc-sh-v3-cmd-shfmt]
   short = "go:mvdan.cc/sh/v3/cmd/shfmt"
   full = "go:mvdan.cc/sh/v3/cmd/shfmt"
   explicit_backend = true

   [lua-language-server]
   short = "lua-language-server"
   full = "aqua:LuaLS/lua-language-server"
   explicit_backend = false

   [lua-ls]
   short = "lua_ls"
   full = "aqua:LuaLS/lua-language-server"
   explicit_backend = false

   [npm-bash-language-server]
   short = "npm:bash-language-server"
   full = "npm:bash-language-server"
   explicit_backend = true

   [ruby]
   short = "ruby"
   full = "core:ruby"
   explicit_backend = true

   [shellcheck]
   short = "shellcheck"
   full = "aqua:koalaman/shellcheck"
   explicit_backend = false

   [shfmt]
   short = "shfmt"
   full = "aqua:mvdan/sh"
   explicit_backend = false
   ```

1. The `downloads` directory

   ```sh
   # Jump into global mise tool downloads directory.
   cd ~/.local/share/mise/downloads

   # Delete the actual installs.
   rm -rf aqua-koalaman-shellcheck
   rm -rf aqua-lua-ls-lua-language-server
   rm -rf go-mvdan-cc-sh-v3-cmd-shfmt
   rm -rf lua-language-server
   rm -rf lua-ls
   rm -rf npm-bash-language-server
   rm -rf ruby
   rm -rf shellcheck
   rm -rf shfmt
   ```

1. The `shims` directory

   Finally, I cleaned out the `shims` directory, but it got tricky because there's
   multiple shims per tool. I needed to keep the NodeJS shims intact.

   ```sh
   # Jump into global mise shims directory.
   cd ~/.local/share/mise/shims

   # Delete the non-NodeJS shims.
   rm bash-language-server
   rm bundle
   rm bundler
   rm erb
   rm gem
   rm irb
   rm lua-language-server
   rm minitest
   rm racc
   rm rake
   rm rbs
   rm rdbg
   rm rdoc
   rm ri
   rm ruby
   rm shellcheck
   rm shfmt
   rm syntax_suggest
   rm test-unit
   rm typeprof
   ```

   It looks like these soft linked shims were the missing link that lead to my confusion.
   They all point to `/opt/homebrew/bin/mise` which must be looking at the invocation and
   then running the installed tool despite being previously "removed."

   ```text
   lrwxr-xr-x@ - blitterated 22 Jun 16:34 bash-language-server -> /opt/homebrew/bin/mise
   lrwxr-xr-x@ - blitterated 22 Jun 16:34 bundle -> /opt/homebrew/bin/mise
   lrwxr-xr-x@ - blitterated 22 Jun 16:34 bundler -> /opt/homebrew/bin/mise
   lrwxr-xr-x@ - blitterated 18 May 10:00 corepack -> /opt/homebrew/bin/mise
   lrwxr-xr-x@ - blitterated 22 Jun 16:34 erb -> /opt/homebrew/bin/mise
   lrwxr-xr-x@ - blitterated 22 Jun 16:34 gem -> /opt/homebrew/bin/mise
   lrwxr-xr-x@ - blitterated 22 Jun 16:34 irb -> /opt/homebrew/bin/mise
   lrwxr-xr-x@ - blitterated 20 Jun 23:01 lua-language-server -> /opt/homebrew/bin/mise
   lrwxr-xr-x@ - blitterated 22 Jun 16:34 minitest -> /opt/homebrew/bin/mise
   lrwxr-xr-x@ - blitterated 18 May 10:00 node -> /opt/homebrew/bin/mise
   lrwxr-xr-x@ - blitterated 18 May 10:00 npm -> /opt/homebrew/bin/mise
   lrwxr-xr-x@ - blitterated 18 May 10:00 npx -> /opt/homebrew/bin/mise
   lrwxr-xr-x@ - blitterated 22 Jun 16:34 racc -> /opt/homebrew/bin/mise
   lrwxr-xr-x@ - blitterated 22 Jun 16:34 rake -> /opt/homebrew/bin/mise
   lrwxr-xr-x@ - blitterated 22 Jun 16:34 rbs -> /opt/homebrew/bin/mise
   lrwxr-xr-x@ - blitterated 22 Jun 16:34 rdbg -> /opt/homebrew/bin/mise
   lrwxr-xr-x@ - blitterated 22 Jun 16:34 rdoc -> /opt/homebrew/bin/mise
   lrwxr-xr-x@ - blitterated 22 Jun 16:34 ri -> /opt/homebrew/bin/mise
   lrwxr-xr-x@ - blitterated 22 Jun 16:34 ruby -> /opt/homebrew/bin/mise
   lrwxr-xr-x@ - blitterated 22 Jun 16:34 shellcheck -> /opt/homebrew/bin/mise
   lrwxr-xr-x@ - blitterated 22 Jun 16:34 shfmt -> /opt/homebrew/bin/mise
   lrwxr-xr-x@ - blitterated 22 Jun 16:34 syntax_suggest -> /opt/homebrew/bin/mise
   lrwxr-xr-x@ - blitterated 22 Jun 16:34 test-unit -> /opt/homebrew/bin/mise
   lrwxr-xr-x@ - blitterated 22 Jun 16:34 typeprof -> /opt/homebrew/bin/mise
   ```

   It was somewhat tricky to determine what shim went with which install, but here's what I found out.

   | Tool                 | Shim                 |
   | -------------------- | -------------------- |
   | bash-language-server | bash-language-server |
   | bash-language-server | shellcheck           |
   | bash-language-server | shfmt                |
   | lua-language-server  | lua-language-server  |
   | NodeJS               | corepack             |
   | NodeJS               | node                 |
   | NodeJS               | npm                  |
   | NodeJS               | npx                  |
   | Ruby                 | bundle               |
   | Ruby                 | bundler              |
   | Ruby                 | erb                  |
   | Ruby                 | gem                  |
   | Ruby                 | irb                  |
   | Ruby                 | minitest             |
   | Ruby                 | racc                 |
   | Ruby                 | rake                 |
   | Ruby                 | rbs                  |
   | Ruby                 | rdbg                 |
   | Ruby                 | rdoc                 |
   | Ruby                 | ri                   |
   | Ruby                 | ruby                 |
   | Ruby                 | syntax_suggest       |
   | Ruby                 | test-unit            |
   | Ruby                 | typeprof             |


## References

* [SO: Where does npm install packages?](https://stackoverflow.com/questions/5926672/where-does-npm-install-packages)

