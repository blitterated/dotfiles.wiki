# Neovim 0.12 and mise LSP Quick Setup

Ensure the `nvmise` function is defined and loaded from the shell's rc file.

## Setup mise environment

These commands set up the mise enviroment and jump into the Neovim+mise install directory.

```sh
eval "$(nvmise setup)"
cd "${MISE_GLOBAL_CONFIG_ROOT}"
```


## Search for an LSP with mise

### Standard search

```sh
mise search ruff
```

```text
Tool        Description
ruff        An extremely fast Python linter and code formatter, written in Rust. https://github.com/astral-sh/ruff
trufflehog  Find, verify, and analyze leaked credentials. https://github.com/trufflesecurity/trufflehog
```

### Search using a mise backend

```sh
mise search npm:pyright
```

```text
Tool                              Description
npm:pyright                       Type checker for the Python language
npm:pyright-to-gitlab-ci          Convert the pyright json output into gitlab-ci codeclimate format report
npm:pyright-typeserver            Type Server Protocol (TSP) server for the Python language, powered by Pyright
...
```


## LSP Install Example: Pyright

Ensure you've run `nvmise` and are in the Neovim+mise install directory.

```sh
mise use npm:pyright
```

```text
✓ installed 1 tool in 1.8s: npm:pyright@1.1.414
mise ~/.config/mise/config.toml tools: npm:pyright@1.1.414
```


## Pyright LSP Config

### Change to Config Dir

```sh
cd "$(chezmoi source-path)/dot_config/nvim/lsp"
```


### Download Pyright LSP Config

[GH: nvim-lspconfig](https://raw.githubusercontent.com/neovim/nvim-lspconfig/refs/heads/master/lsp/pyright.lua)

```sh
curl -O "https://raw.githubusercontent.com/neovim/nvim-lspconfig/refs/heads/master/lsp/pyright.lua"
```


### Edit Pyright LSP Config

Open the `pyright.lua` config file in an editor.

```sh
nvim pyright.lua
```

Add the following below the comment block at the top.

```lua
local neovim_mise_config_root = vim.fn.stdpath('config') .. '/mise'
local neovim_mise_tool_install_dir = vim.fn.stdpath('data') .. '/mise'
```

In the `return` block at the bottom, replace this:

```lua
  cmd = { 'pyright-langserver', '--stdio' },
```

...with this:

```lua
  cmd = { 'mise', 'x', 'pyright', '--', 'pyright-langserver', '--stdio' },
  cmd_env = {
    --MISE_VERBOSE = "1",
    MISE_GLOBAL_CONFIG_ROOT=neovim_mise_config_root,
    MISE_GLOBAL_CONFIG_FILE=neovim_mise_config_root .. "/config/mise.toml",
    MISE_CEILING_PATHS=neovim_mise_config_root,
    MISE_INSTALLS_DIR=neovim_mise_tool_install_dir
  },
```


## Edit Neovim lsp-config.lua

Open the `lsp-config.lua` config file in an editor.

```sh
nvim "$(chezmoi source-path)/dot_config/nvim/plugin/lsp-config.lua"
```

Add the following to `lsp-config.lua` and save it.

```lua
vim.lsp.enable({ "pyright" })
```
__NOTE:__ The argument to `vim.lsp.enable({})` must match the LSP's config file name in `$(chezmoi source-path)/dot_config/nvim/lsp`.


## Add `pyright` tool alias in Neovim `mise.toml`

Open the Neovim `mise.toml` in an editor.

```sh
nvim "$(chezmoi source-path)/dot_config/nvim/mise/config/mise.toml"
```

Add a `[tool_alias]` for Pyright

```toml
[tool_alias]
...
pyright = "npm:pyright"
...
```


## Apply Changes with chezmoi

```sh
chezmoi apply
```
