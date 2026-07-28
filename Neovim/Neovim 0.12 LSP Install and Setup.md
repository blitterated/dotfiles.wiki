# Neovim 0.12 LSP Install and Setup

This doc assumes that [`chezmoi`](https://www.chezmoi.io/) is being used to manage configuration and dot files.


## Settings of Interest

I read the `mise` docs, and these settings looked to be effective for creating a Neovim specific environment for mise.


### [`MISE_ENV`](https://mise.jdx.dev/configuration/settings.html#env) & Configuration Environments

The [`MISE_ENV`](https://mise.jdx.dev/configuration/settings.html#env) setting enables profile-specific config files such as `.mise.neovim.toml`.

There are [three ways](https://mise.jdx.dev/configuration/environments.html#config-environments) to set the `mise` environment:

1. __CLI flag:__ `-E development` or `--env development`
1. __Environment variable:__ `MISE_ENV=development`
1. __`.miserc.toml` file:__ `env = ["development"]`


__NOTES:__

* _Can `MISE_ENV` be used with the --global flag?_
  * Does having `~/.config/mise/config.toml` and a `~/.config/mise/config.neovim.toml` side by side make sense?

* _A Better Approach:_
  * Create a `~/.config/nvim/mise/config.neovim.toml`.
  * Set `MISE_CEILING_PATHS` to `~/.config/nvim`.
    * Prevents `mise` from reading config files in and above `~/.config/nvim`, e.g. `~/.config/mise/config.toml`.
  * Set `MISE_ENV` to `neovim`.
    * Prevents any other `config.toml` or `mise.toml` from being read.
    * The CLI flag seems cleaner than tacking `MISE_ENV=foo` in front of commands.


### [`MISE_INSTALLS_DIR`](https://mise.jdx.dev/directories.html#local-share-mise-installs)

This is where tools are installed to when running `mise install`.

__Default:__ `~/.local/share/mise/installs`

__Example:__ `mise install node@20.0.0` will install to `~/.local/share/mise/installs/node/20.0.0`.

You can set the `MISE_INSTALLS_DIR` environment variable to override this location.


### [`ceiling_paths`](https://mise.jdx.dev/configuration/settings.html#ceiling_paths)

| Param. Type  | Env. Var.            | Default Value |
| ------------ | -------------------- | ------------- |
| `string[]`   | `MISE_CEILING_PATHS` | `[]`          |

Directories where mise stops searching for config files.

Setting this to a list of directories will stop the search when one of those directories is reached.
Config files in the ceiling directory itself are excluded—only directories below it are searched.

This is an early-init setting: it must be set in `.miserc.toml`, environment variables, or CLI flags.

See also: [Templates in .miserc.toml](https://mise.jdx.dev/configuration/environments.html#templates-in-miserc-toml)

__NOTES:__

* Seems like a good way to jail Neovim specific `mise` configuration.
  * Use in conjunction with `global_config_file`, `global_config_root`,


### [`global_config_file`](https://mise.jdx.dev/configuration/settings.html#global_config_file)

| Param. Type        | Env. Var.                 | Default Value |
| ------------------ | ------------------------- | ------------- |
| `string(optional)` | `MISE_GLOBAL_CONFIG_FILE` | `$HOME`       |

Path to the global `mise` config file.

This can only be set via the `MISE_GLOBAL_CONFIG_FILE` environment variable.
The value is the fully qualified path to the desired global config file.


### [`global_config_root`](https://mise.jdx.dev/configuration/settings.html#global_config_root)

| Param. Type        | Env. Var.                 | Default Value |
| ------------------ | ------------------------- | ------------- |
| `string(optional)` | `MISE_GLOBAL_CONFIG_ROOT` | `$HOME`       |

Path which is used as `{{config_root}}` for the global config file.

This can only be set via the `MISE_GLOBAL_CONFIG_ROOT` environment variable.
The value is the fully qualified path to the desired global config file.


### [`ignored_config_paths`](https://mise.jdx.dev/configuration/settings.html#ignored_config_paths)

| Param. Type  | Env. Var.                   | Default Value |
| ------------ | --------------------------- | ------------- |
| `string[]`   | `MISE_IGNORED_CONFIG_PATHS` | `[]`          |

This is a list of config paths that mise will ignore.

This is an early-init setting: it must be set in `.miserc.toml`, environment variables, or CLI flags.

See also: [Templates in .miserc.toml](https://mise.jdx.dev/configuration/environments.html#templates-in-miserc-toml)


### [`override_config_filenames`](https://mise.jdx.dev/configuration/settings.html#override_config_filenames)

| Param. Type | Env. Var.                        | Default Value |
| ------------| -------------------------------- | ------------- |
| `string[]`  | `MISE_OVERRIDE_CONFIG_FILENAMES` | `[]`          |

If set, `mise` will ignore default config files like `mise.toml` and use these filenames instead.

This is an early-init setting: it must be set in `.miserc.toml`, environment variables, or CLI flags.


### [`shared_install_dirs`](https://mise.jdx.dev/configuration/settings.html#ignored_config_paths)

| Param. Type          | Env. Var.                  | Default Value |
| -------------------- | -------------------------- | ------------- |
| `string[](optional)` | `MISE_SHARED_INSTALL_DIRS` | None          |

A list of additional directories to search for installed tool versions.
These directories are checked after the primary install directory (`~/.local/share/mise/installs`) when looking for installed tools.
They are read-only—mise will never install tools into these directories.


### [`activate_aggressive`](https://mise.jdx.dev/configuration/settings.html#activate_aggressive)

| Param. Type  | Env. Var.                  | Default Value |
| ------------ | -------------------------- | ------------- |
| `boolean`    | `MISE_ACTIVATE_AGGRESSIVE` | `None`        |

Pushes tools' bin-paths to the front of PATH instead of allowing modifications of PATH after activation to take precedence.


## Isolate `mise` directories, configuration, and tools for Neovim

### Why?

To run LSPs in an isolated context just for Neovim.

The obvious option is to use the global config. However, `mise` [loads the global config as part of the config hierarchy](https://mise.jdx.dev/configuration.html#configuration-hierarchy).
Anything in the global config will be included unless it's overridden by the project's `mise.toml`.


### Specify Neovim specific mise directories for configuration and tool installation

Here's how to isolate `mise` configuration and tool installation directories for Neovim.


#### Standard mise tool installation directories

These are good to have on hand.

| Location          | Path                             | Notes                                  |
| ----------------- | -------------------------------- | -------------------------------------- |
| System            | `/usr/local/share/mise/installs` | a.k.a. `MISE_SYSTEM_DATA_DIR/installs` |
| User              | `~/.local/share/mise/installs`   | a.k.a. the primary install directory   |

References:

* [`shared_install_dirs`](https://mise.jdx.dev/configuration/settings.html#shared_install_dirs)
* [Shared tools in multi-user containers](https://mise.jdx.dev/mise-cookbook/docker.html#shared-tools-in-multi-user-containers)


#### __EXAMPLE:__ Setting Environment Variables for an LSP's Process

[`vim.lsp.ClientConfig`](https://neovim.io/doc/user/lsp/#vim.lsp.ClientConfig) supports `cmd_env`,
a setting that takes a lua table of environment variables to be set before running `cmd`.

Here's a hypothetical example from an LSP config that would live in `$HOME/.config/nvim/lsp/`.

```lua
local nvim_config_root = vim.fn.stdpath('config')
local nvim_tool_install_root = vim.fn.stdpath('data') .. "/mise/installs/"

return {
  cmd = { 'mise', 'x', 'lua_ls', '--', 'lua-language-server' },
  cmd_env = {
    -- force the global config to live under Neovim's config tree.
    MISE_GLOBAL_CONFIG_ROOT = nvim_config_root .. "/mise/",
    MISE_GLOBAL_CONFIG_FILE = nvim_config_root .. "/mise/config/mise.toml",

    -- isolated installs of neovim related tools (LSPs and deps) to a dir under neovim's data dir.
    MISE_INSTALLS_DIR = nvim_tool_install_root,

    -- prevent merging any config files found above nvim_config_root.
    MISE_CEILING_PATHS = [ nvim_config_root ],
  },
  filetypes = { 'lua' },
}
```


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


## Manual Setup and Installation

### Prerequisites

Set up the following before installing LSPs with `vim.lsp`.


#### Dev Machine Setup

##### Install Tools

1. Install [`mise`](https://mise.jdx.dev/getting-started.html).
1. Install [`tree-sitter-cli`](https://github.com/tree-sitter/tree-sitter-cli).
1. In Neovim, install [`nvim-treesitter`](https://github.com/nvim-treesitter/nvim-treesitter).


##### Setup up the Isolated Environment

Add the following to your shell's startup file, e.g. `.bashrc` or `.zshrc`:

```sh
nvmise () {
  case $1 in
    help)    # Display a help synopsis, then exit.
      cat <<-'HELPDOC'
			nvmise

			Emit eval-able bash script for setting up or tearing down
			environment variables that change mise''s global config
			location for an isolated mise config for Neovim.

			examples: nvmise help
			          eval "$(nvmise setup)"
			          eval "$(nvmise teardown)"

			usage: nvmise [help] [su|setup] [td|teardown]

			help          Displays this help text.
			su|setup      Environmental set up script for an isolated Neovim mise config.
			td|teardown   Environmental teardown script for an isolated Neovim mise config.
			HELPDOC
      ;;
    su|setup)       # Set Neovim/mise environment variables.
      cat <<-'SETUP'
			nvim_config_root="$(nvim -l <( echo "print(vim.fn.stdpath('config'))" ) 2>&1)"
			nvim_data_dir="$(nvim -l <( echo "print(vim.fn.stdpath('data'))" ) 2>&1)"
			export MISE_GLOBAL_CONFIG_ROOT="${nvim_config_root}/mise"
			export MISE_GLOBAL_CONFIG_FILE="${nvim_config_root}/mise/config/mise.toml"
			export MISE_CEILING_PATHS="${nvim_config_root}/mise"
			export MISE_INSTALLS_DIR="${nvim_data_dir}/mise"
			SETUP
      ;;
    td|teardown)    # Unset Neovim/mise environment variables.
      cat <<-'TEARDOWN'
			unset MISE_GLOBAL_CONFIG_ROOT
			unset MISE_GLOBAL_CONFIG_FILE
			unset MISE_CEILING_PATHS
			unset MISE_INSTALLS_DIR
			TEARDOWN
      ;;
    *)              # Any other arguments are incorrect.
      printf 'WARN: Unknown option (ignored): %s\n' "$1" >&2
      ;;
  esac
}
```


##### Create config and install directories

```sh
mkdir -p "$( dirname "${MISE_GLOBAL_CONFIG_FILE}" )"
mkdir -p "${MISE_INSTALLS_DIR}"
```

##### Change directories into the isolated `config_root` for `mise`.

```sh
cd "${MISE_GLOBAL_CONFIG_ROOT}"
```


##### Create the `lsp` directory for Neovim/LSP configuration

```sh
cd "$(chezmoi source-path)/.."
mkdir -p home/dot_config/nvim/lsp
```


##### Create `plugin/lsp-config.lua`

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


##### Install node and npm with mise

```sh
mise use -g --pin node@lts
```

```text
gpg: Signature made Thu May 21 08:19:35 2026 CDT
gpg:                using EDDSA key 5BE8A3F6C8A5C01D106C0AD820B1A390B168D356
gpg: Good signature from "Antoine du Hamel <antoine.duhamel@platformatic.dev>" [unknown]
gpg:                 aka "Antoine du Hamel <duhamelantoine1995@gmail.com>" [unknown]
node@24.16.0    11.13.0                                              ✔
mise ~/.config/nvim/mise/config/mise.toml tools: node@24.16.0
```

Double Check the install.

```sh
bat -p config/mise.toml
```

```text
[tools]
node = "24.16.0"
```

```sh
ls -l "${MISE_INSTALLS_DIR}"
```

```text
drwxr-xr-x@  - blitterated 17 Jun 23:11 node
.rw-r--r--@ 64 blitterated 17 Jun 23:11 .mise-installs.toml
```

```sh
bat -p "${MISE_INSTALLS_DIR}/.mise-installs.toml"
```

```text
[node]
short = "node"
full = "core:node"
explicit_backend = true
```


##### Add Neovim's mise config to chezmoi repo

```sh
chezmoi add config/mise.toml
```


### Lua

#### Install `lua-language-server` with `mise`

```sh
mise use -g aqua:LuaLS/lua-language-server
```

```text
aqua:LuaLS/lua-language-server@3.18.2 extract lua-language-server-3.18.2-darwin-arm64.tar.gz                                                                           ✔
mise ~/.config/nvim/mise/config/mise.toml tools: aqua:LuaLS/lua-language-server@3.18.2
```

Double Check the install.

```sh
bat -p config/mise.toml
```

```text
[tools]
"aqua:LuaLS/lua-language-server" = "latest"
node = "24.16.0"
```

```sh
ls -l "${MISE_INSTALLS_DIR}"
```

```text
drwxr-xr-x@   - blittterated 20 Jun 23:01 aqua-lua-ls-lua-language-server
drwxr-xr-x@   - blittterated 17 Jun 23:11 node
.rw-r--r--@ 204 blittterated 20 Jun 23:01 .mise-installs.toml
```

```sh
bat -p "${MISE_INSTALLS_DIR}/.mise-installs.toml"
```

```text
[aqua-lua-ls-lua-language-server]
short = "aqua:LuaLS/lua-language-server"
full = "aqua:LuaLS/lua-language-server"
explicit_backend = true
...
```


##### Push config changes into chezmoi repo

Update `mise`'s `config.toml` in the chezmoi repository with the one in `$XDG_CONFIG_HOME/mise`.

```sh
chezmoi re-add config/mise.toml
```


#### Add Neovim configuration for `lua-language-server`.

1. Grab the [default configuration for `lua-language-server`](https://raw.githubusercontent.com/neovim/nvim-lspconfig/refs/heads/master/lsp/lua_ls.lua) from [`neovim/nvim-lspconfig`](https://github.com/neovim/nvim-lspconfig).
1. Drop it in the chezmoi repo under `./home/dot_config/nvim/lsp`.


#### Use `mise` to run `lua-language-server`

Edit the downloaded config to use `mise` to run `lua-language-server`.

Add the following lines above the final table returned by `lua_ls.lua`.

```lua
local neovim_mise_config_root = vim.fn.stdpath('config') .. '/mise'
local neovim_mise_tool_install_dir = vim.fn.stdpath('data') .. '/mise'
```

Change the command (`cmd`) returned in the table to the following:

```lua
cmd = { 'mise', 'x', 'lua_ls', '--', 'lua-language-server' },
```

Ensure the isolated environment by adding the following below the above command:

```lua
cmd_env = {
  MISE_GLOBAL_CONFIG_ROOT=neovim_mise_config_root,
  MISE_GLOBAL_CONFIG_FILE=neovim_mise_config_root .. "/config/mise.toml",
  MISE_CEILING_PATHS=neovim_mise_config_root,
  MISE_INSTALLS_DIR=neovim_mise_tool_install_dir
},
```

Apply the changes:

```sh
chezmoi apply
```


#### Enable `lua-language-server` in Neovim

Make sure you're in the root of the chezmoi repository, and open `lsp-config.lua`.

```sh
nvim ./home/dot_config/nvim/lsp/lsp-config.lua
```

Add the following to the above file, and save it.

```lua
vim.lsp.enable({ "lua_ls" })
```


#### Apply config changes with chezmoi

```sh
chezmoi apply
```

```text
diff --git a/.config/nvim/lsp/lua_ls.lua b/.config/nvim/lsp/lua_ls.lua
index d062c5216a1beffea58942b5b4c6b5faa3d08405..bc780a5a47f5e82844a1fb2f9c54714e7b9e151c 100644
--- a/.config/nvim/lsp/lua_ls.lua
+++ b/.config/nvim/lsp/lua_ls.lua
@@ -79,6 +79,9 @@   'selene.toml',
   'selene.yml',
 }

+local neovim_mise_config_root = vim.fn.stdpath('config') .. '/mise'
+local neovim_mise_tool_install_dir = vim.fn.stdpath('data') .. '/mise'
+
 ---@type vim.lsp.Config
 return {
   -- lua_ls is installed and managed by mise.
@@ -93,6 +96,13 @@   --     lua_ls               - lua-language-server tool_alias as specified in mise's global config.toml
   --     --                   - Expects command string to follow. a.k.a. --command [-c].
   --     lua-language-server  - The command string to be run
   cmd = { 'mise', 'x', 'lua_ls', '--', 'lua-language-server' },
+  cmd_env = {
+    --MISE_VERBOSE = "1",
+    MISE_GLOBAL_CONFIG_ROOT=neovim_mise_config_root,
+    MISE_GLOBAL_CONFIG_FILE=neovim_mise_config_root .. "/config/mise.toml",
+    MISE_CEILING_PATHS=neovim_mise_config_root,
+    MISE_INSTALLS_DIR=neovim_mise_tool_install_dir
+  },

   filetypes = { 'lua' },
   root_markers = vim.fn.has('nvim-0.11.3') == 1 and { root_markers1, root_markers2, { '.git' } }
```


#### Testing

##### Enable the isolated environment

Source your updated rc file from _"Setup up the Isolated Environment"_ above:

```sh
source ~/.bashrc
```

or

```sh
source ~/.zshrc
```

Load the isolated mise environment:

```sh
eval "$(nvmise setup)"
```


##### XXX

```sh
mise x lua_ls -- lua-language-server
```






# YOU ARE HERE





### Bash

#### Install `bash-language-server` dependencies

##### `shellcheck`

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


##### `shfmt`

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


#### Install `bash-language-server` with `mise` and Node.js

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


##### Add Neovim configuration for `bash-language-server`.

1. Grab the [default configuration for `bash-language-server`](https://raw.githubusercontent.com/neovim/nvim-lspconfig/refs/heads/master/lsp/bashls.lua) from [`neovim/nvim-lspconfig`](https://github.com/neovim/nvim-lspconfig).
1. Drop it in the chezmoi repo under `./home/dot_config/nvim/lsp`.


##### Configure Neovim to use `mise` to run `bash-language-server`

Edit the downloaded config to use `mise` to run `bash-language-server` by changing the command (`cmd`) returned in the table to use:

```lua
cmd = { 'mise', 'x', 'node', '--', 'bash-language-server', 'start' },
```


##### Enable `bash-language-server` in Neovim

Make sure you're in the root of the chezmoi repository, and open `lsp-config.lua`.

```sh
nvim ./home/dot_config/nvim/lsp/lsp-config.lua
```

Add the following to the above file, and save it.

```lua
vim.lsp.enable({ "bashls" })
```

__NOTE:__ The argument to `vim.lsp.enable({})` must match the LSP's config file name in `$XDG_CONFIG_HOME\nvim\lsp`.


##### Testing

__TODO__


### AWK

#### Install `awk-language-server` deps for code formatting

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


#### Install `awk-language-server` with `mise`

```sh
mise x node -- npm i -g awk-language-server
```

```text
added 13 packages in 5s
```


#### Add Neovim configuration for `awk-language-server`.

1. Grab the [default configuration for `awk-language-server`](https://raw.githubusercontent.com/neovim/nvim-lspconfig/refs/heads/master/lsp/awk_ls.lua) from [`neovim/nvim-lspconfig`](https://github.com/neovim/nvim-lspconfig).
1. Drop it in the chezmoi repo under `./home/dot_config/nvim/lsp`.


##### Use `mise` to run `awk-language-server`

Edit the downloaded config to use `mise` to run `awk-language-server` by changing the command (`cmd`) returned in the table to use:

```lua
cmd = { 'mise', 'x', 'node', '--', 'awk-language-server' },
```


#### Enable `awk-language-server` in Neovim

Make sure you're in the root of the chezmoi repository, and open `lsp-config.lua`.

```sh
nvim ./home/dot_config/nvim/lsp/lsp-config.lua
```

Add the following to the above file, and save it.

```lua
vim.lsp.enable({ "awk_ls" })
```

#### Testing

__TODO__


### Python

#### Install `zuban`

```sh
TODO
```

```text
TODO
```

Update `mise`'s `config.toml` in the chezmoi repository with the one in `$XDG_CONFIG_HOME/mise`.

```sh
chezmoi re-add ~/.config/mise/config.toml
```


#### Add Neovim configuration for `zuban`.

1. Grab the [default configuration for `zuban`](https://raw.githubusercontent.com/neovim/nvim-lspconfig/refs/heads/master/lsp/zuban.lua) from [`neovim/nvim-lspconfig`](https://github.com/neovim/nvim-lspconfig).
1. Drop it in the chezmoi repo under `./home/dot_config/nvim/lsp`.


#### Enable `zuban` in Neovim

Make sure you're in the root of the chezmoi repository, and open `lsp-config.lua`.

```sh
nvim ./home/dot_config/nvim/lsp/lsp-config.lua
```

Add the following to the above file, and save it.

```lua
vim.lsp.enable({ "zuban" })
```


#### Testing

__TODO__

















## Automating Setup with Lua

### Fetch Neovim configuration and data paths

There's `stdpath()`, in Neovim's Lua API for fetching these paths.

From `:h stdpath`

```text
stdpath({what})                                                *stdpath()* *E6100*
    Returns |standard-path| locations of various default files and
    directories. The locations are driven by |base-directories|
    which you can configure via |$NVIM_APPNAME| or the `$XDG_…`
    environment variables.

    {what}       Type    Description
    cache        String  Cache directory: arbitrary temporary
                         storage for plugins, etc.
    config       String  User configuration directory. |init.vim|
                         is stored here.
    config_dirs  List    Other configuration directories.
    data         String  User data directory.
    data_dirs    List    Other data directories.
    log          String  Logs directory (for use by plugins too).
    run          String  Run directory: temporary, local storage
                 for sockets, named pipes, etc.
    state        String  Session state: storage for backupdir,
                 file drafts, |shada|, swap, undo, 'viewdir'.

    Example: vim
        echo stdpath("config")

            Parameters:
                ('cache'|'config'|'config_dirs'|'data'|'data_dirs'|'log'|'run'|'state')

            Return:
                (string|string[])
```

#### Default Values

...and convenient Neovim commands to fetch them.

|    Key        |    Value                      |    Neovim Lua Command                 |
| ------------- | ----------------------------- | ---------------------------           |
| `cache`       | `$HOME/.cache/nvim`           | `lua print(vim.fn.stdpath('cache'))`  |
| `config`      | `$HOME/.config/nvim`          | `lua print(vim.fn.stdpath('config'))` |
| `config_dirs` | `/opt/homebrew/etc/xdg/nvim`<br/>`/etc/xdg/nvim` | `lua for k,v in pairs(vim.fn.stdpath('config_dirs')) do print (k,v) end` |
| `data`        | `$HOME/.local/share/nvim`     | `lua print(vim.fn.stdpath('data'))`   |
| `data_dirs`   | `/usr/Local/share/nvim`<br/>`/usr/share/nvim`<br/>`/Applications/Ghostty.app/Contents/Resources/ghostty/../nvim` | `lua for k,v in pairs(vim.fn.stdpath('data_dirs')) do print (k,v) end` |
| `log`         | `$HOME/.local/state/nvim`     | `lua print(vim.fn.stdpath('log'))`    |
| `run`         | `/var/folders/zz/<random_chars>/T/nvim.blitterated/<random_chars>` | `lua print(vim.fn.stdpath('run'))` |
| `state`       | `$HOME/.local/state/nvim`     | `lua print(vim.fn.stdpath('state'))`  |


#### Fetch Neovim's configuration root

```lua
nvim_config_root="$(nvim -l <( echo "print(vim.fn.stdpath('config'))" ) 2>&1)"
```

This will allow us to create a configuration directory specifically for `mise` inside Neovim's configuration directory.


#### Fetch Neovim's data path

```lua
nvim_data_dir="$(nvim -l <( echo "print(vim.fn.stdpath('data'))" ) 2>&1)"
```

This will allow us to create a tool installation directory specifically for `mise` inside Neovim's data directory.






















## Resources

* [Sam Natale - Neovim LSP Myth: You DON'T Need Plugins (The 5-Tier Setup)](https://www.youtube.com/watch?v=yI9R13h9IEE)
* [Install lua-language-server](https://luals.github.io/#neovim-install)
* [How to Set Custom Mise Installs Directory](https://pyk.sh/cookbooks/devtools/mise-custom-installs-dir)
* [How to Set Up Node.js and pnpm with Mise](https://pyk.sh/cookbooks/devtools/how-to-setup-node-pnpm-with-mise)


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


## Example `mise.toml` with dependencies

```toml
[tools]
node = "lts"
"aqua:LuaLS/lua-language-server" = "latest"
"aqua:koalaman/shellcheck"       = "latest"
"go:mvdan.cc/sh/v3/cmd/shfmt"    = "latest"
"npm:bash-language-server"       = { version = "latest", depends = ["aqua:koalaman/shellcheck", "go:mvdan.cc/sh/v3/cmd/shfmt"] }
"npm:prettier"                   = "latest"
"npm:prettier-plugin-awk"        = { version = "latest", depends = ["npm:prettier"] }
"npm:npm:prettier-plugin-awk"    = { version = "latest", depends = ["npm:prettier", "npm:prettier-plugin-awk"] }
```


## bashls Error Triage

While mucking about with config files, I ran into an error that prevented the bash-language-server from starting.

This is the startup command specified in `~/.config/nvim/lsp/bashls.lua`:

```toml
cmd = { 'mise', 'x', 'node', '--', 'bash-language-server', 'start' },
```

Here's what was in the log file:

```sh
bat ~/.local/state/nvim/lsp.log
```

```text
[ERROR][2026-05-19 10:14:54] ...lar/neovim/0.12.2/share/nvim/runtime/lua/vim/lsp/log.lua:151
    "rpc"   "mise"  "stderr"
    mise ERROR "bash-language-server" couldn't exec process: No such file or directory
    mise ERROR Run with --verbose or MISE_VERBOSE=1 for more information\n"
```

I added another setting to XXX to enable verbose logging:

```toml
cmd_env = { MISE_VERBOSE = "1" },
```

Here's the verbose logging output:

```sh
bat ~/.local/state/nvim/lsp.log
```

```text
[ERROR][2026-05-19 12:28:28] ...lar/neovim/0.12.2/share/nvim/runtime/lua/vim/lsp/log.lua:151
    "rpc"   "mise"  "stderr"
    DEBUG Version: 2026.4.25 macos-arm64 (2026-04-28)
    DEBUG ARGS: mise x node -- bash-language-server start
    DEBUG [vfox] Getting metadata for yarn
    DEBUG config: ~/.config/mise/config.toml
    Error:
        0: "bash-language-server" couldn't exec process: No such file or directory
        Location:
            src/cli/exec.rs:
        Version:
            2026.4.25 macos-arm64 (2026-04-28)
            Backtrace omitted.
            Run with RUST_BACKTRACE=1 environment variable to display it.
            Run with RUST_BACKTRACE=full to include source snippets."
```

Unfortunately, the problem went away on it's own. I believe the error was due to a mildly corrupted terminal session. I'll keep this section for a bit, just in case.


## Undo First Installation Attempt

I installed LSPs into mise's global config and tool install directory for the First Pass at all this.
This was before I figured out the isolation aspect.

### Determine mise's and NodeJS' configured directories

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



### Configuration State Before Tool Removal

#### mise config file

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


#### mise Tool Installation Directory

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

#### .mise-installs.toml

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


#### mise's npm packages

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


### Ordering of Tool Removal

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


### Uninstallation commands


| Lang | Type | Name                 | Uninstall Command                                      |
| ---- | ---- | -------------------- | ------------------------------------------------------ |
| AWK  | Dep  | prettier-plugin-awk  | `mise x node -- npm uninstall -g prettier-plugin-awk`  |
| AWK  | Dep  | prettier             | `mise x node -- npm uninstall -g prettier`             |
| AWK  | LSP  | awk-language-server  | `mise x node -- npm uninstall -g awk-language-server`  |
| Bash | Dep  | shellcheck           | `mise use -g aqua:koalaman/shellcheck`                 |
| Bash | Dep  | shfmt                | `mise use -g go:mvdan.cc/sh/v3/cmd/shfmt`              |
| Bash | LSP  | bash-language-server | `mise x node -- npm uninstall -g bash-language-server` |
| Lua  | LSP  | lua-language-server  | `mise use -g aqua:LuaLS/lua-language-server`           |


### Uninstall global LSP related packages installed using npm.

I naively installed these packages using the NodeJS instance installed by mise.
I should have used the npm backend that mise supplies us instead.

#### Package Snapshot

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


#### Delete npm packages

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


#### Confirm Uninstallation

Finally, double check what's currently installed by npm against the previous snapshot.

```sh
mise x node -- npm list -g --depth=0
```

```text
/Users/blitterated/.local/share/mise/installs/node/24.15.0/lib
├── corepack@0.34.6
└── npm@11.13.0
```


### Uninstall global LSP related packages installed using mise backends.

#### Package Snapshot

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


#### Uninstall mise managed LSP tools:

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


#### Confirm Uninstallation

Finally, double check what's currently installed by mise against the previous snapshot.

```sh
mise ls -g
```

```text
Tool  Version  Source                      Requested
node  24.15.0  ~/.config/mise/config.toml  24.15.0
```


### Ha Ha! Joke's on you! They're still installed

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


### References

* [SO: Where does npm install packages?](https://stackoverflow.com/questions/5926672/where-does-npm-install-packages)


## Run Lua code in a terminal with `nvim -l`

Why? I want programmatic access to Neovim configuration settings from the shell.



### Fetch Neovim configuration settings within Neovim

...using Lua in Command Mode.

Neovim configuration directory:

```lua
lua =vim.fn.stdpath('config')
```

Neovim ancestor directory for sub-installations:

```lua
lua =vim.fn.stdpath('data')
```


### Fetch Neovim configuration settings from a shell prompt

Neovim configuration directory:

```sh
nvim -l <( echo "print(vim.fn.stdpath('config'))" )
```

Neovim ancestor directory for sub-installations:

```sh
nvim -l <( echo "print(vim.fn.stdpath('data'))" )
```

Same as above, but store the paths in variables:

```sh
nvim_config_root="$(nvim -l <( echo "print(vim.fn.stdpath('config'))" ) 2>&1)"
nvim_data_dir="$(nvim -l <( echo "print(vim.fn.stdpath('data'))" ) 2>&1)"

echo "nvim_config_root:  ${nvim_config_root}"
echo "nvim_data_dir:     ${nvim_data_dir}"
```

```text
nvim_config_root:  /Users/blitterated/.config/nvim
nvim_data_dir:     /Users/blitterated/.local/share/nvim
```


### Setup mise Environment Variables for Isolation

```sh
nvim_config_root="$(nvim -l <( echo "print(vim.fn.stdpath('config'))" ) 2>&1)"
export MISE_GLOBAL_CONFIG_ROOT="${nvim_config_root}/mise"
export MISE_GLOBAL_CONFIG_FILE="${nvim_config_root}/mise/config/mise.toml"
export MISE_CEILING_PATHS="${nvim_config_root}/mise"

nvim_data_dir="$(nvim -l <( echo "print(vim.fn.stdpath('data'))" ) 2>&1)"
export MISE_INSTALLS_DIR="${nvim_data_dir}/mise"
```


```sh
echo "MISE_GLOBAL_CONFIG_ROOT: ${MISE_GLOBAL_CONFIG_ROOT}"
echo "MISE_GLOBAL_CONFIG_FILE: ${MISE_GLOBAL_CONFIG_FILE}"
echo "MISE_CEILING_PATHS:      ${MISE_CEILING_PATHS}"
echo "MISE_INSTALLS_DIR:       ${MISE_INSTALLS_DIR}"
```


### References

* [How do you run a Lua function from the Neovim command line?](https://vi.stackexchange.com/questions/46097/how-do-you-run-a-lua-function-from-the-neovim-command-line/46099#46099)


#### Help Text from `nvim --help`

```text
Usage:
  nvim [options] [file ...]

Options:
  --cmd <cmd>           Execute <cmd> before any config
  +<cmd>, -c <cmd>      Execute <cmd> after config and first file
  -l <script> [args...] Execute Lua <script> (with optional args)
  -S <session>          Source <session> after loading the first file
  -s <scriptin>         Read Normal mode commands from <scriptin>
  -u <config>           Use this config file

  -d                    Diff mode
  -es, -Es              Silent (batch) mode
  -h, --help            Print this help message
  -i <shada>            Use this shada file
  -n                    No swap file, use memory only
  -o[N]                 Open N windows (default: one per file)
  -O[N]                 Open N vertical windows (default: one per file)
  -p[N]                 Open N tab pages (default: one per file)
  -R                    Read-only (view) mode
  -v, --version         Print version information
  -V[N][file]           Verbose [level][file]

  --                    Only file names after this
  --api-info            Write msgpack-encoded API metadata to stdout
  --clean               "Factory defaults" (skip user config and plugins, shada)
  --embed               Use stdin/stdout as a msgpack-rpc channel
  --headless            Don't start a user interface
  --listen <address>    Serve RPC API from this address
  --remote[-subcommand] Execute commands remotely on a server
  --server <address>    Connect to this Nvim server
  --startuptime <file>  Write startup timing messages to <file>

See ":help startup-options" for all options.
```


#### Help Text from `:help startup-options`

```text
-l {script} [args]
                Executes Lua {script} non-interactively (no UI) with optional
                [args] after processing any preceding Nvim |cli-arguments|,
                then exits. Exits 1 on Lua error. See |-S| to run multiple Lua
                scripts without args, with a UI.
                                                                    *lua-args*
                All [args] are treated as {script} arguments and stored in the
                Lua `_G.arg` global table, thus "-l" ends processing of Nvim
                arguments. The {script} name is stored at `_G.arg[0]`.

                Sets 'verbose' to 1 (like "-V1"), so Lua `print()` writes to
                output, as well as other message-emitting functions like
                |:echo|.
                If {script} prints messages and doesn't cause Nvim to exit,
                Nvim ensures output ends with a newline.

                Arguments before "-l" are processed before executing {script}.
                This example quits before executing "foo.lua": >
                        nvim +q -l foo.lua
<                This loads Lua module "bar" before executing "foo.lua": >
                        nvim +"lua require('bar')" -l foo.lua
<                                                                   *lua-shebang*
                You can set the "shebang" of the script so that Nvim executes
                the script when called with "./" from a shell (remember to
                "chmod u+x"): >
                        #!/usr/bin/env -S nvim -l
<
                Skips user |config| unless |-u| was given.
                Disables plugins unless 'loadplugins' was set.
                Disables |shada| unless |-i| was given.
                Disables swapfile (like |-n|).

-ll {script} [args]
                Executes a Lua script, similarly to |-l|, but the editor is not
                initialized. This gives a Lua environment similar to a worker
                thread. See |lua-loop-threading|.

                Unlike `-l` no prior arguments are allowed.
```
