# Neovim 0.12 LSP Install and Setup

This doc assumes that [`chezmoi`](https://www.chezmoi.io/) is being used to manage configuration and dot files.

## Things to Know

### Tool Dependencies

`mise` is mostly set up to manage a *project's* dependencies. It *can* manage tool dependencies, but there's a few things to know:

* There's no `mise` command for managing tool dependencies. It's all done in the config file.
* The dependencies must have their own entry in the config file's `[Tools]` section.
* A "dependency" for a tool is typically another tool.
  * Example: `ruff` depends on `python`:

    ```toml
    [tools]
    "pipx:ruff" = { version = "latest", depends = ["python"] }
    ```


## Prerequisites

Set up the following before installing LSPs with `vim.lsp`.


### Dev Machine Setup

1. Install [`mise`](https://mise.jdx.dev/getting-started.html).
1. Install [`tree-sitter-cli`](https://github.com/tree-sitter/tree-sitter-cli).
1. In Neovim, install [`nvim-treesitter`](https://github.com/nvim-treesitter/nvim-treesitter).


### Create the `lsp` directory for Neovim/LSP configuration

```sh
cd "$(chezmoi source-path)/.."
mkdir home/dot_config/nvim/lsp
```


### Create `plugin/lsp-config.lua`

The initial config contains:

* A placeholder for enabling LSPs, `vim.lsp.enable({ 'LSPNAMEGOESHERE' })`
* General autocompletion enablement for LSPs that support it.
* General enablement of virtual lines for current cursor line to show errors, warnings, etc.

Make sure you're in the root of the chezmoi repository

Create `lsp-config.lua` with a heredoc:

```sh
cat <<'LSPCONFIG' > ./home/plugin/lsp-config.lua
-- Enable installed LSPs
--   Arguments to `vim.lsp.enable` come from the LSP config filenames
--   found in $XDG_CONFIG_HOME/nivm/lsp/lua_ls.lua.
--vim.lsp.enable({ 'LSPNAMEGOESHERE' })


-- General LSP Configuration

-- Enable autocompletion if the LSP supports it
-- See: https://github.com/mplusp/minimal-nvim-0.11-lsp-setup/blob/main/lua/config/lsp.lua
vim.api.nvim_create_autocmd('LspAttach', {
  callback = function(ev)
    local client = vim.lsp.get_client_by_id(ev.data.client_id)
    if client and client:supports_method(vim.lsp.protocol.Methods.textDocument_completion) then

      vim.opt.completeopt = { 'menu', 'menuone', 'noinsert', 'fuzzy', 'popup' }
      vim.lsp.completion.enable(true, client.id, ev.buf, { autotrigger = true })

      -- Show autocompletion manually with Ctrl-space
      vim.keymap.set('i', '<C-Space>',
        function() vim.lsp.completion.get() end,
        { desc = 'LSP: show autocompletion (manual)' }
      )

      -- Format code using LSP
      vim.keymap.set('n', '<leader>lf', vim.lsp.buf.format, { desc = 'LSP: format code' })

    end
  end,
})

-- Diagnostics, display virtual lines for Warnings or Errors
-- See: https://github.com/mplusp/minimal-nvim-0.11-lsp-setup/blob/main/lua/config/lsp.lua
vim.diagnostic.config({
  --virtual_lines = true -- Show all virtual lines
  virtual_lines = { current_line = true }, -- Only show virtual line for current cursor line
})
LSPCONFIG
```


### Install `node` and `npm` with `mise`

```sh
mise use -g --pin node@lts
```

```text
gpg: Signature made Thu Apr 16 02:15:43 2026 CDT
gpg:                using EDDSA key 5BE8A3F6C8A5C01D106C0AD820B1A390B168D356
gpg: Good signature from "Antoine du Hamel <antoine.duhamel@platformatic.dev>" [unknown]
gpg:                 aka "Antoine du Hamel <duhamelantoine1995@gmail.com>" [unknown]
node@24.15.0                   11.12.1                                                                                    ✔
mise ~/.config/mise/config.toml tools: node@24.15.0
```


## Lua

### Install `lua-language-server` with `mise`

```sh
mise use -g aqua:LuaLS/lua-language-server
```

```text
aqua:LuaLS/lua-language-server@3.18.1 extract lua-language-server-3.18.1-darwin-arm64.tar.gz                                         ✔
mise ~/Library/CloudStorage/Dropbox/Articles/Neovim/mise.toml tools: aqua:LuaLS/lua-language-server@3.18.1
```

Update `mise`'s `config.toml` in the chezmoi repository with the one in `$XDG_CONFIG_HOME/mise`.

```sh
chezmoi re-add ~/.config/mise/config.toml
```


### Add Neovim configuration for `lua-language-server`.

1. Grab the [default configuration for `lua-language-server`](https://raw.githubusercontent.com/neovim/nvim-lspconfig/refs/heads/master/lsp/lua_ls.lua) from [`neovim/nvim-lspconfig`](https://github.com/neovim/nvim-lspconfig).
1. Drop it in the chezmoi repo under `./home/dot_config/nvim/lsp`.


#### Use `mise` to run `lua-language-server`

Edit the downloaded config to use `mise` to run `lua-language-server` by changing the command (`cmd`) returned in the table to use:

```lua
cmd = { 'mise', 'x', 'lua_ls', '--', 'lua-language-server' },
```


### Enable `lua-language-server` in Neovim

Make sure you're in the root of the chezmoi repository, and open `lsp-config.lua`.

```sh
nvim ./home/dot_config/nvim/lsp/lsp-config.lua
```

Add the following to the above file, and save it.

```lua
vim.lsp.enable({ "lua_ls" })
```


### Testing

__TODO__


## Bash

### Install `bash-language-server` with `mise` and Node.js


#### `shellcheck`

Install:

```sh
mise use -g aqua:koalaman/shellcheck
```

```text
aqua:koalaman/shellcheck@0.11.0 extract shellcheck-v0.11.0.darwin.aarch64.tar.xz                                                            ✔
mise ~/.config/mise/config.toml tools: aqua:koalaman/shellcheck@0.11.0
```

Test:

```sh
mise x shellcheck -- shellcheck <( echo -n "#! /usr/bin/env bash\n(( 1 + 2.0 ))" )
```

```text
In /dev/fd/11 line 2:
(( 1 + 2.0 ))
       ^-^ SC2079 (error): (( )) doesn't support decimals. Use bc or awk.
```


#### `shfmt`

Install:

Went with the `go` backend because it appears to install only `shfmt` from [`mvdan/sh`](https://github.com/mvdan/sh).

* `aqua:mvdan/sh`
* `asdf:luizm/asdf-shfmt`
* `go:mvdan.cc/sh/v3/cmd/shfmt`

```sh
mise use -g go:mvdan.cc/sh/v3/cmd/shfmt
```

```text
go: downloading mvdan.cc/sh/v3 v3.13.1
go: downloading mvdan.cc/sh v2.6.4+incompatible
go: downloading mvdan.cc/editorconfig v0.3.0
go: downloading github.com/rogpeppe/go-internal v1.14.1
go: downloading golang.org/x/term v0.41.0
go: downloading github.com/google/renameio/v2 v2.0.2
go: downloading golang.org/x/sys v0.42.0
go:mvdan.cc/sh/v3/cmd/shfmt@3.13.1 install                                                                                                  ✔
mise ~/.config/mise/config.toml tools: go:mvdan.cc/sh/v3/cmd/shfmt@latest
```

Test:

```sh
mise x shfmt -- shfmt <<'CODE'
names=('Tammy' 'Timmy' 'Tommy' 'Tony' 'Tron')

for name in "$names[@]}"
do
echo "Name: ${name}"
done
CODE
```

```text
names=('Tammy' 'Timmy' 'Tommy' 'Tony' 'Tron')

for name in "$names[@]}"; do
        echo "Name: ${name}"
done
```


#### Install `bash-language-server`

##### `bash-language-server`

```sh
mise x node -- npm i -g bash-language-server
```

```text
added 40 packages in 393ms
```

__PRO-TIP:__ View the `bash-language-server` launch script with the following:

        ```sh
        bat $(mise x node -- which bash-language-server)
        ```


### Add Neovim configuration for `bash-language-server`.

1. Grab the [default configuration for `bash-language-server`](https://raw.githubusercontent.com/neovim/nvim-lspconfig/refs/heads/master/lsp/bashls.lua) from [`neovim/nvim-lspconfig`](https://github.com/neovim/nvim-lspconfig).
1. Drop it in the chezmoi repo under `./home/dot_config/nvim/lsp`.


#### Use `mise` to run `bash-language-server`

Edit the downloaded config to use `mise` to run `bash-language-server` by changing the command (`cmd`) returned in the table to use:

```lua
cmd = { 'mise', 'x', 'node', '--', 'bash-language-server', 'start' },
```


### Enable `bash-language-server` in Neovim

Make sure you're in the root of the chezmoi repository, and open `lsp-config.lua`.

```sh
nvim ./home/dot_config/nvim/lsp/lsp-config.lua
```

Add the following to the above file, and save it.

```lua
vim.lsp.enable({ "bashls" })
```

__NOTE:__ The argument to `vim.lsp.enable({})` must match the LSP's config file name in `$XDG_CONFIG_HOME\nvim\lsp`.


### Testing

__TODO__



## AWK

### Install `awk-language-server` with `mise`

```sh
mise x node -- npm i -g awk-language-server
```

```text
added 13 packages in 5s
```

### Install deps for code formatting

[Prettier](https://github.com/prettier/prettier):

```sh
mise x node -- npm i -g prettier
```

```text
added 1 package in 371ms
```

[Prettier AWK Plugin](https://github.com/Beaglefoot/prettier-plugin-awk):

```sh
mise x node -- npm i -g prettier-plugin-awk
```

```text
added 8 packages in 3s
```


### Add Neovim configuration for `awk-language-server`.

1. Grab the [default configuration for `awk-language-server`](https://raw.githubusercontent.com/neovim/nvim-lspconfig/refs/heads/master/lsp/awk_ls.lua) from [`neovim/nvim-lspconfig`](https://github.com/neovim/nvim-lspconfig).
1. Drop it in the chezmoi repo under `./home/dot_config/nvim/lsp`.


#### Use `mise` to run `awk-language-server`

Edit the downloaded config to use `mise` to run `awk-language-server` by changing the command (`cmd`) returned in the table to use:

```lua
cmd = { 'mise', 'x', 'node', '--', 'awk-language-server' },
```


### Enable `awk-language-server` in Neovim

Make sure you're in the root of the chezmoi repository, and open `lsp-config.lua`.

```sh
nvim ./home/dot_config/nvim/lsp/lsp-config.lua
```

Add the following to the above file, and save it.

```lua
vim.lsp.enable({ "awk_ls" })
```

### Testing

__TODO__












## Python

### Install `zuban`

```sh

```

```text

```

Update `mise`'s `config.toml` in the chezmoi repository with the one in `$XDG_CONFIG_HOME/mise`.

```sh
chezmoi re-add ~/.config/mise/config.toml
```


### Add Neovim configuration for `zuban`.

1. Grab the [default configuration for `zuban`](https://raw.githubusercontent.com/neovim/nvim-lspconfig/refs/heads/master/lsp/zuban.lua) from [`neovim/nvim-lspconfig`](https://github.com/neovim/nvim-lspconfig).
1. Drop it in the chezmoi repo under `./home/dot_config/nvim/lsp`.


### Enable `zuban` in Neovim

Make sure you're in the root of the chezmoi repository, and open `lsp-config.lua`.

```sh
nvim ./home/dot_config/nvim/lsp/lsp-config.lua
```

Add the following to the above file, and save it.

```lua
vim.lsp.enable({ "zuban" })
```


### Testing

__TODO__






## Resources

* [Sam Natale - Neovim LSP Myth: You DON'T Need Plugins (The 5-Tier Setup)](https://www.youtube.com/watch?v=yI9R13h9IEE)
* [Install lua-language-server](https://luals.github.io/#neovim-install)



# Appendix

## LSP Keybindings

`Shift-K`: Show hover text
`Ctrl-x, Ctrl-o`: Show completions
`Ctrl-s`: Show LSP signature help


## LSPs and Dependencies List

This is how it looked before I switched from,

    ```sh
    mise x node -- npm i -g bash-language-server
    ```

to

    ```sh
    mise use npm:bash-language-server
    ```


* NodeJS
  * `mise use node@lts`
* Lua
  * `mise use -g aqua:LuaLS/lua-language-server`
* Bash
  * `mise x node -- npm i -g bash-language-server`
  * Deps
    * Shellcheck
      * `mise use -g aqua:koalaman/shellcheck`
    * shfmt
      * `mise use -g go:mvdan.cc/sh/v3/cmd/shfmt`
* `mise x node -- npm i -g awk-language-server`
  * `mise x node -- npm i -g prettier`
  * `mise x node -- npm i -g prettier-plugin-awk`
