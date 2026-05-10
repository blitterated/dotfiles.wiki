# `mise`

## Install `mise` with Homebrew

```sh
brew install mise
```

```text
==> Fetching downloads for: mise
✔︎ Bottle Manifest mise (2026.4.11)            Downloaded    9.7KB/  9.7KB
✔︎ Bottle Manifest usage (3.2.0)               Downloaded    7.4KB/  7.4KB
✔︎ Bottle usage (3.2.0)                        Downloaded    2.9MB/  2.9MB
✔︎ Bottle mise (2026.4.11)                     Downloaded   33.1MB/ 33.1MB
==> Installing mise dependency: usage
==> Pouring usage--3.2.0.arm64_tahoe.bottle.tar.gz
🍺  /opt/homebrew/Cellar/usage/3.2.0: 13 files, 8.5MB
==> Pouring mise--2026.4.11.arm64_tahoe.bottle.tar.gz
==> Caveats
If you are using fish shell, mise will be activated for you automatically.
==> Summary
🍺  /opt/homebrew/Cellar/mise/2026.4.11: 15 files, 88.7MB
==> Running `brew cleanup mise`...
Disable this behaviour by setting `HOMEBREW_NO_INSTALL_CLEANUP=1`.
Hide these hints with `HOMEBREW_NO_ENV_HINTS=1` (see `man brew`).
==> Caveats
zsh completions have been installed to:
  /opt/homebrew/share/zsh/site-functions
==> mise
If you are using fish shell, mise will be activated for you automatically.
```


## Operations

### Show currently used config paths

```sh
mise config ls
```

```text
Path                                                      Tools
~/Library/CloudStorage/Dropbox/Articles/Neovim/mise.toml  aqua:LuaLS/lua-language-server
```


### Install a tool

In current project directory:

```sh
mise use aqua:LuaLS/lua-language-server
```

```text
aqua:LuaLS/lua-language-server@3.18.1 extract lua-language-server-3.18.1-darwin-arm64.tar.gz    ✔
mise ~/Library/CloudStorage/Dropbox/Articles/Neovim/mise.toml tools: aqua:LuaLS/lua-language-server@3.18.1
```

`mise` will create a `mise.toml` file in the CWD.

```sh
bat mise.toml
```

```text
─────┬──────────────────────────────────────────────────────
     │ File: mise.toml
     │ Size: 52 B
─────┼──────────────────────────────────────────────────────
   1 │ [tools]
   2 │ "aqua:LuaLS/lua-language-server" = "latest"
─────┴──────────────────────────────────────────────────────
```

Globally

```sh
mise use --global aqua:LuaLS/lua-language-server
```

```text
aqua:LuaLS/lua-language-server@3.18.1 extract lua-language-server-3.18.1-darwin-arm64.tar.gz  ✔
mise ~/.config/mise/config.toml tools: aqua:LuaLS/lua-language-server@3.18.1
```

You can find the installed binary for this example in a few versioned folders:

* `${HOME}/.local/share/mise/installs/aqua-lua-ls-lua-language-server/3/bin/lua-language-server`
* `${HOME}/.local/share/mise/installs/aqua-lua-ls-lua-language-server/3.18/bin/lua-language-server`
* `${HOME}/.local/share/mise/installs/aqua-lua-ls-lua-language-server/3.18.1/bin/lua-language-server`
* `${HOME}/.local/share/mise/installs/aqua-lua-ls-lua-language-server/latest/bin/lua-language-server`


#### Resources

* [`mise use` documentation](https://mise.jdx.dev/dev-tools/#mise-use)


### Add a tool's dependencies to config file


```toml
[tools]
"pipx:ruff" = { version = "latest", depends = ["python"] }
```


### Execute a tool

__Usage:__ `mise exec <TOOL@VERSION> -- <COMMAND>...`
_- or -_
__Usage:__ `mise x <TOOL@VERSION> -- <COMMAND>...`

```sh
mise x lua-language-server -- lua-language-server
```

```text
lua-language-server@3.18.1     extract lua-language-server-3.18.1-darwin-arm64.tar.gz        ✔
Content-Length: 55

{"jsonrpc":"2.0","method":"$/hello","params":["world"]}
```


### Uninstall a tool

#### In current project directory

```sh
mise rm aqua:LuaLS/lua-language-server
```

This will bring up a TUI dialog asking you to verify removal

```text
remove aqua:LuaLS/lua-language-server@3.18.1 ?


   Yes     No     All

←/→ toggle • y/n/a/enter submit
aqua:LuaLS/lua-language-server@3.18.1
```

__WARNING:__ This TUI messes with the command's output and history in the terminal. *:cringe:*

On confirmation, `mise` will uninstall the tool, and remove it from the `mise.toml` file in the CWD.


```sh
bat mise.toml
```

```text
─────┬──────────────────────────────────────────────────────
     │ File: mise.toml   <EMPTY>
     │ Size: 0 B
─────┴──────────────────────────────────────────────────────
```

Globally

```sh
???
```


### View the tool registry

```sh
mise registry | bat
```


## What is `.miserc.toml`?

`.miserc.toml` is read before any other configuration files. It's mainly used for setting [`env`](https://mise.jdx.dev/configuration/settings.html#env).

File locations searched in order of precedence:

1. Project: `/.miserc.toml` and `/.config/miserc.toml/` in current directory and parent directories
1. User Global: `$HOME/.config/mise/miserc.toml`
1. System Global: `/etc/mise/miserc.toml`


## Best way to manage NodeJS tools with `mise`?

`mise` supports `npm` as a tool backend. See [Backend Architecture/Language Package Managers](https://mise.jdx.dev/dev-tools/backend_architecture.html#language-package-managers)


### Test installing NodeJS tools with the `npm` back end and a local `mise.toml`

#### Create test files and folders

```sh
mkdir mise_and_nodejs && cd $_
touch mise.toml
```


#### Install tools with the `npm` back end

##### Install `bash-language-server`

```sh
mise use npm:bash-language-server
```

The process seemed to be hung, so I killed it


##### Install NodeJS

```sh
mise use node@lts
```

```text
node@24.15.0                                  ✔
mise ~/Development/blitterated/mise_and_nodejs/mise.toml tools: node@24.15.0
```

```sh
bat mise.toml
```

```text
─────┬────────────────────────────────────────────
     │ File: mise.toml
     │ Size: 21 B
─────┼────────────────────────────────────────────
   1 │ [tools]
   2 │ node = "lts"
─────┴────────────────────────────────────────────
```


##### Rerun the `bash-language-server` install

```sh
mise use npm:bash-language-server
```

```text
npm:bash-language-server@5.6.0   run `npm fund` for details                  ✔
mise ~/Development/blitterated/mise_and_nodejs/mise.toml tools: npm:bash-language-server@5.6.0
```

```sh
bat mise.toml
```

```text
─────┬────────────────────────────────────────────
     │ File: mise.toml
     │ Size: 59 B
─────┼────────────────────────────────────────────
   1 │ [tools]
   2 │ node = "lts"
   3 │ "npm:bash-language-server" = "latest"
─────┴────────────────────────────────────────────
```


##### Install `bash-language-server` dependencies.

Open `mise.toml` in an editor and add `bash-language-server`'s dependencies.
Change the `"npm:bash-language-server" = "latest"` line to the following:

```toml
"npm:bash-language-server" = { version = "latest", depends = ["aqua:koalaman/shellcheck", "go:mvdan.cc/sh/v3/cmd/shfmt"] }
```

```sh
bat mise.toml
```

```text
─────┬───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
     │ File: mise.toml
     │ Size: 144 B
─────┼───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
   1 │ [tools]
   2 │ node = "lts"
   3 │ "npm:bash-language-server" = { version = "latest", depends = ["aqua:koalaman/shellcheck", "go:mvdan.cc/sh/v3/cmd/shfmt"] }
─────┴───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
```

Run a bare `mise install`

```sh
mise install
```

```text
go:mvdan.cc/sh/v3/cmd/shfmt@3.13.1 install
```

It upgraded `shfmt`. It's likely because `shfmt` is listed under `[Tools]` in the global `config.toml` for `mise`.




__YOUAREHERE__




## Resources

* Installation
  * [Installing Mise - Homebrew](https://mise.jdx.dev/installing-mise.html#homebrew)
* Mise Environment Variables
  * [Mise Environment Variables](https://mise.jdx.dev/configuration.html#environment-variables)
    * This is buried in the Configuration/`mise.toml` doc.
  * [Settings](https://mise.jdx.dev/configuration/settings.html)
    * More comprehensive list of settings and their associated environment variables
* Setting MISE_ENV in .miserc.toml
  * [Setting MISE_ENV in .miserc.toml](https://mise.jdx.dev/configuration/environments.html#setting-mise-env-in-miserc-toml)
