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


#### Tools

1. Install [`mise`](https://mise.jdx.dev/getting-started.html).
1. Install [`tree-sitter-cli`](https://github.com/tree-sitter/tree-sitter-cli).
1. In Neovim, install [`nvim-treesitter`](https://github.com/nvim-treesitter/nvim-treesitter).


#### nvmise()

Add the following `nvmise()` function to your shell's startup file, e.g. `.bashrc` or `.zshrc`.

It will export the necessary environment vars for isolating a Neovim mise configuration.

__NOTE:__ The tabs in the code fence below are significant. They allow for indenting the heredoc,
but will not show up in the output later on. Obviously, this behavior is specified by the `-`
after the `<<`.

```sh
nvmise () {
  # Default to "setup" if no sub-command given.
  local command = ${1:-setup}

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


#### Environment Setup

__WARNING:__ Following sections require this environmental setup.

1. If needed, source your shell's rc file.

   ```sh
   . ~/.zshrc
   ```

1. Setup the mise environment variables to point to the Neovim mise configuration.

   ```sh
   eval "$(nvmise setup)"
   ```


1. Quick sanity check.

   ```sh
   env | grep MISE
   ```

   ```text
   MISE_GLOBAL_CONFIG_ROOT=/Users/blitterated/.config/nvim/mise
   MISE_GLOBAL_CONFIG_FILE=/Users/blitterated/.config/nvim/mise/config/mise.toml
   MISE_CEILING_PATHS=/Users/blitterated/.config/nvim/mise
   MISE_INSTALLS_DIR=/Users/blitterated/.local/share/nvim/mise
   ```


#### Neovim Config Folders and Files

1. Create config and install directories

   ```sh
   mkdir -p "$( dirname "${MISE_GLOBAL_CONFIG_FILE}" )"
   mkdir -p "${MISE_INSTALLS_DIR}"
   ```


1. Create the `lsp` directory for Neovim/LSP configuration

   ```sh
   cd "$(chezmoi source-path)/.."
   mkdir -p home/dot_config/nvim/lsp
   ```


1. Create `plugin/lsp-config.lua`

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


### NodeJS

__WARNING:__ It's a good idea to make sure that NodeJS is the first tool installed with mise when it comes to LSPs.

1. Change directories into the isolated `config_root` for `mise`.

   ```sh
   cd "${MISE_GLOBAL_CONFIG_ROOT}"
   ```


1. Install NodeJS.


   ```sh
   mise use --pin node@lts
   ```

   ```text
   gpg: Signature made Thu May 21 08:19:35 2026 CDT
   gpg:                using EDDSA key 5BE8A3F6C8A5C01D106C0AD820B1A390B168D356
   gpg: Good signature from "Antoine du Hamel <antoine.duhamel@platformatic.dev>" [unknown]
   gpg:                 aka "Antoine du Hamel <duhamelantoine1995@gmail.com>" [unknown]
   node@24.16.0    11.13.0                                              ✔
   mise ~/.config/nvim/mise/config/mise.toml tools: node@24.16.0
   ```


1. Double Check the install.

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


1. Add Neovim's mise config to chezmoi repo

   The first install in any directory will create this file.

   ```sh
   chezmoi add "${MISE_GLOBAL_CONFIG_FILE}"
   ```


### Lua Language Server

[LuaLS repo](https://github.com/LuaLS)

1. Install `lua-language-server` with `mise`

   ```sh
   mise use aqua:LuaLS/lua-language-server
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


1. Add `lua_ls` tool alias in Neovim `mise.toml`

   Open the Neovim `mise.toml` in an editor.

   ```sh
   nvim "${MISE_GLOBAL_CONFIG_FILE}"
   ```

   Add a `[tool_alias]` section under the `[tools]` section if it doesn't exist, and add an alias 
   called `lua_ls`. It should look something like this when done:

   ```toml
   [tools]
   node = "24.16.0"
   "aqua:LuaLS/lua-language-server" = "latest"

   [tool_alias]
   lua_ls = "aqua:LuaLS/lua-language-server"
   ```


1. Push config changes into chezmoi repo

   Update `mise`'s `config.toml` in the chezmoi repository with the one in `$XDG_CONFIG_HOME/mise`.

   ```sh
   chezmoi re-add "${MISE_GLOBAL_CONFIG_FILE}"
   ```


1. Add Neovim configuration for `lua-language-server`.

   1. Grab the [default configuration for `lua-language-server`](https://raw.githubusercontent.com/neovim/nvim-lspconfig/refs/heads/master/lsp/lua_ls.lua) from [`neovim/nvim-lspconfig`](https://github.com/neovim/nvim-lspconfig).
   1. Drop it in the chezmoi repo under `./home/dot_config/nvim/lsp`.


1. Use `mise` to run `lua-language-server`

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


1. Enable `lua-language-server` in Neovim

   Open `lsp-config.lua` in an editor.

   ```sh
   nvim "$(chezmoi source-path)/dot_config/nvim/plugin/lsp-config.lua"
   ```

   Add the following to the above file, and save it.

   ```lua
   vim.lsp.enable({ "lua_ls" })
   ```
   __NOTE:__ The argument to `vim.lsp.enable({})` must match the LSP's config file name in `$(chezmoi source-path)/dot_config/nvim/lsp`.


1. Apply config changes with chezmoi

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


1. Neovim LSP `:checkhealth`

   Run the following in Neovim's Command Mode.

   ```text
   checkhealth vim.lsp
   ```

   You should see a `lua_ls` sub-section under the `vim.lsp: Enabled Configurations` section.

   ```text
   vim.lsp: Enabled Configurations ~
   - lua_ls:
     - cmd: { "mise", "x", "lua_ls", "--", "lua-language-server" }
     - cmd_env: {
         MISE_CEILING_PATHS = "/Users/pete/.config/nvim/mise",
         MISE_GLOBAL_CONFIG_FILE = "/Users/pete/.config/nvim/mise/config/mise.toml",
         MISE_GLOBAL_CONFIG_ROOT = "/Users/pete/.config/nvim/mise",
         MISE_INSTALLS_DIR = "/Users/pete/.local/share/nvim/mise"
       }
   ```


1. Quick Testing

   Open a Lua file in Neovim.

   ```sh
   nvim ~/.config/nvim/lsp/lua_ls.lua
   ```


### Bash Language Server

#### `shellcheck`

[shellcheck repo](https://github.com/koalaman/shellcheck)

bash-language-server uses `shellcheck` for linting.

1. Installation

   ```sh
   mise use aqua:koalaman/shellcheck
   ```

   ```text
   aqua:koalaman/shellcheck@0.11.0 extract shellcheck-v0.11.0.darwin.aarch64.tar.xz                                                                        ✔
   mise ~/.config/nvim/mise/mise.toml tools: aqua:koalaman/shellcheck@0.11.0
   ```


1. Quick Test

   ```sh
   mise x shellcheck -- shellcheck <( echo -n "#! /usr/bin/env bash\n(( 1 + 2.0 ))" )
   ```

   ```text
   In /dev/fd/11 line 2:
   (( 1 + 2.0 ))
          ^-^ SC2079 (error): (( )) doesn't support decimals. Use bc or awk.

   For more information:
     https://www.shellcheck.net/wiki/SC2079 -- (( )) doesn't support decimals. U...
   ```


#### `shfmt`

[shfmt repo](https://github.com/mvdan/sh/tree/master/cmd/shfmt)

1. Installation

   Went with the `go` backend because it appears to install only `shfmt` from [`mvdan/sh`](https://github.com/mvdan/sh).

   * `aqua:mvdan/sh`
   * `asdf:luizm/asdf-shfmt`
   * `go:mvdan.cc/sh/v3/cmd/shfmt`

   ```sh
   mise use go:mvdan.cc/sh/v3/cmd/shfmt
   ```

   ```text
   go:mvdan.cc/sh/v3/cmd/shfmt@3.13.1 install                                                                                                              ✔
   mise ~/.config/nvim/mise/mise.toml tools: go:mvdan.cc/sh/v3/cmd/shfmt@3.13.1
   ```


1. Quick Test

   ```sh
    mise x shfmt -- shfmt <<-'CODE'
	names=('Tammy' 'Timmy' 'Tommy' 'Tony' 'Tron')

	for name in "$names[@]}"; do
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


#### `bash-language-server`

[bash-language-server repo](https://github.com/bash-lsp/bash-language-server)

1. Install `bash-language-server` with `mise`

   ```sh
   mise use npm:bash-language-server
   ```

   ```text
   Reshimming mise 24.16.0...
   npm:bash-language-server@5.6.0   run `npm fund` for details                                                                                             ✔
   mise ~/.config/nvim/mise/mise.toml tools: npm:bash-language-server@5.6.0
   ```


1. Add `bashls` tool alias in Neovim `mise.toml`

   Open the Neovim `mise.toml` in an editor.

   ```sh
   nvim "${MISE_GLOBAL_CONFIG_FILE}"
   ```

   Add a `bashls` alias in the `[tool_alias]` section.
   It should look something like this when done:

   ```toml
   ...
   [tool_alias]
   lua_ls = "aqua:LuaLS/lua-language-server"
   bashls = "npm:bash-language-server"
   ```


1. Push config changes into chezmoi repo

   ```sh
   chezmoi re-add "${MISE_GLOBAL_CONFIG_FILE}"
   ```


1. Add Neovim Configuration Files

   1. Grab the [default configuration for `bash-language-server`](https://raw.githubusercontent.com/neovim/nvim-lspconfig/refs/heads/master/lsp/bashls.lua) from [`neovim/nvim-lspconfig`](https://github.com/neovim/nvim-lspconfig).
   1. Drop it in the chezmoi repo under `./home/dot_config/nvim/lsp`.


1. Use `mise` to run `bash-language-server`

   Edit the downloaded config to use `mise` to run `bash-language-server`.

   Add the following lines above the final table returned by `bashls.lua`.

   ```lua
   local neovim_mise_config_root = vim.fn.stdpath('config') .. '/mise'
   local neovim_mise_tool_install_dir = vim.fn.stdpath('data') .. '/mise'
   ```

   Change the command (`cmd`) returned in the table to the following:

   ```lua
   cmd = { 'mise', 'x', 'bashls', '--', 'bash-language-server', 'start' },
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


1. Enable `bash-language-server` in Neovim

   Open `lsp-config.lua` in an editor.

   ```sh
   nvim "$(chezmoi source-path)/dot_config/nvim/plugin/lsp-config.lua"
   ```

   Add the following to the above file, and save it.

   ```lua
   vim.lsp.enable({ "bashls" })
   ```

   __NOTE:__ The argument to `vim.lsp.enable({})` must match the LSP's config file name in `$(chezmoi source-path)/dot_config/nvim/lsp`.


1. Neovim LSP :checkhealth

   Run the following in Neovim's Command Mode.

   ```text
   checkhealth vim.lsp
   ```

   You should see a `bashls` sub-section under the `vim.lsp: Enabled Configurations` section.

   ```text
   vim.lsp: Enabled Configurations ~
   - bashls:
     - cmd: { "mise", "x", "bashls", "--", "bash-language-server", "start" }
     - cmd_env: {
         MISE_CEILING_PATHS = "/Users/pete/.config/nvim/mise",
         MISE_GLOBAL_CONFIG_FILE = "/Users/pete/.config/nvim/mise/config/mise.toml",
         MISE_GLOBAL_CONFIG_ROOT = "/Users/pete/.config/nvim/mise",
         MISE_INSTALLS_DIR = "/Users/pete/.local/share/nvim/mise"
       }
     - filetypes: bash, sh
   ...
   ```


1. Quick Test

   Put the following in a file called `bashls_test.bash` and open it in Neovim.

   ```sh
   # These lines should be fine.
   if [[ 1 ]]
   then
     echo "foo"
   fi

   # The "while" line should generate warnings and errors.
   while true do
     echo "uh oh"
     sleep 10
   done
   ```

   You should see warnings and errors related to a missing semicolon for line 8, `while true do`.


### AWK Language Server

#### `prettier`

[Prettier repo](https://github.com/prettier/prettier)

1. Installation

   ```sh
   mise use npm:prettier
   ```

   ```text
   Reshimming mise 24.16.0...
   npm:prettier@3.9.6               run `npm fund` for details                                                                                             ✔
   mise ~/.config/nvim/mise/config/mise.toml tools: npm:prettier@3.9.6
   ```


1. Quick Test

   __TODO__


#### `prettier-plugin-awk`

[Prettier AWK Plugin repo](https://github.com/Beaglefoot/prettier-plugin-awk)

1. Installation

   ```sh
   mise use npm:prettier-plugin-awk
   ```

   ```text
   Reshimming mise 24.16.0...
   npm:prettier-plugin-awk@0.4.0    run `npm fund` for details                                                                                             ✔
   mise ~/.config/nvim/mise/config/mise.toml tools: npm:prettier-plugin-awk@0.4.0
   ```


1. Quick Test

   __TODO__


#### `awk-language-server`

[awk-language-server repo](https://github.com/Beaglefoot/awk-language-server)

1. Installation

   ```sh
   mise use npm:awk-language-server
   ```

   ```text
   Reshimming mise 24.16.0...
   npm:awk-language-server@0.10.6 added 13 packages in 307ms                                                                                               ✔
   mise ~/.config/nvim/mise/config/mise.toml tools: npm:awk-language-server@0.10.6
   ```


1. Add `awk_ls` tool alias in Neovim `mise.toml`

   Open the Neovim `mise.toml` in an editor.

   ```sh
   nvim "${MISE_GLOBAL_CONFIG_FILE}"
   ```

   Add a `awk_ls` alias in the `[tool_alias]` section.
   It should look something like this when done:

   ```toml
   ...
   [tool_alias]
   lua_ls = "aqua:LuaLS/lua-language-server"
   bashls = "npm:bash-language-server"
   awk_ls = "npm:awk-language-server"
   ```


1. Push config changes into chezmoi repo

   ```sh
   chezmoi re-add "${MISE_GLOBAL_CONFIG_FILE}"
   ```

1. Add Neovim configuration for `awk-language-server`.

   1. Grab the [default configuration for `awk-language-server`](https://raw.githubusercontent.com/neovim/nvim-lspconfig/refs/heads/master/lsp/awk_ls.lua) from [`neovim/nvim-lspconfig`](https://github.com/neovim/nvim-lspconfig).
   1. Drop it in the chezmoi repo under `./home/dot_config/nvim/lsp`.


1. Use `mise` to run `awk-language-server`

   Edit the downloaded config to use `mise` to run `awk-language-server`.

   Add the following lines above the final table returned by `awk_ls.lua`.

   ```lua
   local neovim_mise_config_root = vim.fn.stdpath('config') .. '/mise'
   local neovim_mise_tool_install_dir = vim.fn.stdpath('data') .. '/mise'
   ```

   Change the command (`cmd`) returned in the table to the following:

   ```lua
   cmd = { 'mise', 'x', 'awk_ls', '--', 'awk-language-server' },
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


1. Enable `awk-language-server` in Neovim

   Open `lsp-config.lua` in an editor.

   ```sh
   nvim "$(chezmoi source-path)/dot_config/nvim/plugin/lsp-config.lua"
   ```

   Add the following to the above file, and save it.

   ```lua
   vim.lsp.enable({ "awk_ls" })
   ```


1. Apply the changes with chezmoi

   ```sh
   chezmoi apply
   ```


1. Enable `prettier-awk-plugin` for `awk-language-server`

   __TODO__


1. Neovim LSP :checkhealth

   Run the following in Neovim's Command Mode.

   ```text
   checkhealth vim.lsp
   ```

   You should see an `awk_ls` sub-section under the `vim.lsp: Enabled Configurations` section.

   ```text
   vim.lsp: Enabled Configurations ~
   - awk_ls:
     - cmd: { "mise", "x", "awk_ls", "--", "awk-language-server" }
     - cmd_env: {
         MISE_CEILING_PATHS = "/Users/pete/.config/nvim/mise",
         MISE_GLOBAL_CONFIG_FILE = "/Users/pete/.config/nvim/mise/config/mise.toml",
         MISE_GLOBAL_CONFIG_ROOT = "/Users/pete/.config/nvim/mise",
         MISE_INSTALLS_DIR = "/Users/pete/.local/share/nvim/mise"
       }
     - filetypes: awk
   ```


1. Quick Test

   __TODO__


### Python

[zuban repo](https://github.com/zubanls/zuban)


1. Installation

   ```sh
   TODO
   ```

   ```text
   TODO
   ```


1. Push config changes into chezmoi repo

   Update `mise`'s `config.toml` in the chezmoi repository with the one in `$XDG_CONFIG_HOME/mise`.

   ```sh
   chezmoi re-add "${MISE_GLOBAL_CONFIG_FILE}"
   ```


1. Add Neovim configuration for `zuban`.

   1. Grab the [default configuration for `zuban`](https://raw.githubusercontent.com/neovim/nvim-lspconfig/refs/heads/master/lsp/zuban.lua) from [`neovim/nvim-lspconfig`](https://github.com/neovim/nvim-lspconfig).
   1. Drop it in the chezmoi repo under `./home/dot_config/nvim/lsp`.


1. Enable `zuban` in Neovim

   Open `lsp-config.lua` in an editor.

   ```sh
   nvim "$(chezmoi source-path)/dot_config/nvim/plugin/lsp-config.lua"
   ```

   Add the following to the above file, and save it.

   ```lua
   vim.lsp.enable({ "zuban" })
   ```


1. Quick Test

   __TODO__

















## Automating Setup with Lua

Also see the separate markdown doc: "Run Lua code in the shell using Neovim's runtime.md"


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

Note the injudicious of global installation with `-g`.


* NodeJS
  * `mise use -g node@lts`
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
"npm:awk-language-server"        = { version = "latest", depends = ["npm:prettier", "npm:prettier-plugin-awk"] }
```


## Folder structure and MISE_GLOBAL_CONFIG_ROOT

I just noticed this folder structure while doing more global mise cleanup:

```
~/.local/share/mise
├── downloads
├── installs
├── migrations
└── shims
```

The Neovim specific install folder specified by `MISE_GLOBAL_CONFIG_ROOT` for Neovim doesn't have this structure.
It's basically just `~/.local/share/mise/downloads`.

I thought I may need to create that folder structure, but it looks like mise still uses the global `downloads`,
`migrations`, and `shims` directories. I didn't see any config file settings or env vars to do otherwise.


## mise Configuration Trust Issues

You're installing a tool with mise, and you see a warning like the following:

```text
mise config files in ~/.config/nvim/mise/config are not trusted. Trust them?
```

That means that `MISE_GLOBAL_CONFIG_ROOT` and the rest of the Neovim mise environment has not been configured.

Enable the Neovim mise environment with:


```sh
eval "$(nvmise setup)"
```

See the "nvmise()" sub-section under "Prerequisites" for more info.


## View the Neovim LSP log

```sh
bat ~/.local/state/nvim/lsp.log
```


## Consolidated Language Server Install Script

```sh
# Setup the Neovim mise env vars.
eval "$(nvmise setup)"

# Jump into the Neovim mise global config dir.
cd "${MISE_GLOBAL_CONFIG_ROOT}"

# Install NodeJS before anything else.
mise use --pin node@lts

# Install Lua Language Server.
mise use aqua:LuaLS/lua-language-server

# Install Bash Language Server and dependencies.
mise use aqua:koalaman/shellcheck
mise use go:mvdan.cc/sh/v3/cmd/shfmt
mise use npm:bash-language-server

# Install AWK Language Server and dependencies.
mise use npm:prettier
mise use npm:prettier-plugin-awk
mise use npm:awk-language-server
```
