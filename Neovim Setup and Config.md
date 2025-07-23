# Neovim Setup and Config[^typecraft-neovim-newbs-playlist]

[^typecraft-neovim-newbs-playlist]: [typecraft: Neovim for Newbs](https://www.youtube.com/playlist?list=PLsz00TDipIffreIaUNk64KxTIkQaGguqn)

## First Video

### Install

```sh
brew install neovim
```


### Create the `.config` directory

```sh
md -p ~/.config/nvim
```


### Initial Configuration

Create config file and open for editing.

```sh
nvim ~/.config/nvim/init.lua
```

Configure Line Numbers in `init.lua`

```lua
-- Show line numbers by default
vim.cmd("set number")
```

Configure tabs/spaces. This uses double brackets, `[[ ]]`,  to enable multi-line vimscript in lua.[^lua-guide-vim-commands]

[^lua-guide-vim-commands]: [Vim commands](https://neovim.io/doc/user/lua-guide.html#lua-guide-vim-commands)

```lua
-- Configure Tabs
vim.cmd([[
  set expandtab
  set tabstop=2
  set softtabstop=2
  set shiftwidth=2
]])
```


### lazy.nvim Plugin Manager

Install [lazy.nvim](https://lazy.folke.io/) by adding it to  to `init.lua`[^typecraft-neovim-01-lazy-install].

[^typecraft-neovim-01-lazy-install]: [typecraft: From 0 to IDE in NEOVIM from scratch - EP 1 - lazy.nvim install](https://www.youtube.com/watch?v=zHTeCSVAFNY&list=PLsz00TDipIffreIaUNk64KxTIkQaGguqn&index=1&t=455s)

```lua
-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
      { out, "WarningMsg" },
      { "\nPress any key to exit..." },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end
vim.opt.rtp:prepend(lazypath)
```

Before calling `setup()` for Lazy, set up your leader keys by adding the following to `init.lua`.

```lua
-- Make sure to setup `mapleader` and `maplocalleader` before
-- loading lazy.nvim so that mappings are correct.
-- This is also a good place to setup other settings (vim.opt)
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"
```

Reload Neovim config and test with the `:Lazy` command[^typecraft-neovim-01-lazy-command].

Also run `:checkhealth lazy` and see what it says[^lazy-nvim-install-checkhealth].

Next, add the call to Lazy's `setup()` in a way that the entire config can be modularized into separate files in a plugins directory tree of files[^typecraft-neovim-02-modular-configs].

[^typecraft-neovim-02-modular-configs]: [typecraft: A BEAUTIFUL neovim config with Lazy - EP 2 - Modular Configs](https://www.youtube.com/watch?v=4zyZ3sw_ulc&list=PLsz00TDipIffreIaUNk64KxTIkQaGguqn&index=2&t=420s)

```lua
require("lazy").setup("plugins")
```

Finally, create the root `plugins` folder under the `~/.config/nvim` directory.

```sh
mkdir -p ~/.config/nvim/lua/plugins
```

### Color Schemes

#### Catppuccin

Create and open `catppuccin.lua` in nvim.

```text
:e ~/.config/nvim/lua/plugins/catppuccin.lua
```

Add the following to `catppuccin.lua`.

```lua
return {
  "catppuccin/nvim",
  lazy = false,
  name = "catppuccin",
  priority = 1000,
  config = function()
    vim.cmd.colorscheme "catppuccin"
  end
}
```

#### Everforest

Create and open `everforest.lua` in nvim.

```text
:e ~/.config/nvim/lua/plugins/everforest.lua
```

Add the following to `everforest.lua`.

```lua
return {
  "sainnhe/everforest",
  lazy = false,
  name = "everforest",
  priority = 1000,
  config = function()
    vim.cmd.colorscheme "everforest"
  end
```

#### Sonokai

Create and open `sonokai.lua` in nvim.

```text
:e ~/.config/nvim/lua/plugins/sonokai.lua
```

Add the following to `sonokai.lua`.

```lua
return {
  "sainnhe/sonokai",
  lazy = false,
  name = "sonokai",
  priority = 1000,
  config = function()
    vim.cmd.colorscheme "sonokai"
  end
```

#### VSCode

Create and open `vscode.lua` in nvim.

```text
:e ~/.config/nvim/lua/plugins/vscode.lua
```

Add the following to `vscode.lua`.

```lua
return {
  "Mofiqul/vscode.nvim",
  lazy = false,
  name = "vscode",
  priority = 1000,
  config = function()
    vim.cmd.colorscheme ""
  end
```


### Telescope[^typecraft-neovim-01-telescope]

[^typecraft-neovim-01-telescope]: [typecraft: From 0 to IDE in NEOVIM from scratch - EP 1 - Telescope](https://www.youtube.com/watch?v=zHTeCSVAFNY&list=PLsz00TDipIffreIaUNk64KxTIkQaGguqn&index=1&t=694s)

[Telescope](https://github.com/nvim-telescope/telescope.nvim) is a fuzzy finder and file grepper plugin.

Create and open `telescope.lua` in nvim.

```text
:e ~/.config/nvim/lua/plugins/telescope.lua
```

Add Telescope setup and some key mappings to `telescope.lua`.

```lua
return {
  'nvim-telescope/telescope.nvim',
  tag = '0.1.8',
  dependencies = { 'nvim-lua/plenary.nvim'},
  config = function()
    local builtin = require("telescope.builtin")
    vim.keymap.set('n', '<C-p>', builtin.find_files, {})
    vim.keymap.set('n', '<leader>fg', builtin.live_grep, {})
  end
}
```


### Tree-sitter[^typecraft-neovim-01-tree-sitter]

[^typecraft-neovim-01-tree-sitter]: [typecraft: From 0 to IDE in NEOVIM from scratch - EP 1  - Tree-sitter](https://www.youtube.com/watch?v=zHTeCSVAFNY&list=PLsz00TDipIffreIaUNk64KxTIkQaGguqn&index=1&t=901s)

[Tree-sitter](https://github.com/tree-sitter/tree-sitter) for [Neovim](https://github.com/nvim-treesitter/nvim-treesitter) is an AST parser used for functionality such as highlighting and indentation.

Create and open `treesitter.lua` in nvim.

```text
:e ~/.config/nvim/lua/plugins/treesitter.lua
```

Add Tree-sitter setup and some default parsers to `treesitter.lua`

```lua
return {
  "nvim-treesitter/nvim-treesitter",
  build = ":TSUpdate",
  config = function()
    local config = require("nvim-treesitter.configs")
    config. setup ({
      ensure_installed = {
        "awk",
        "bash",
        "c_sharp",
        "forth",
        "html",
        "java",
        "javascript",
        "json",
        "lua",
        "markdown",
        "markdown_inline",
        "python",
        "ruby",
        "sql",
        "supercollider",
        "tmux",
        "vim"
      },
      highlight = { enable = true },
      indent = { enable = true },
    })
  end
}
```

The `:TSInstall` command can be used to install parsers on the fly.


### Neo-tree[^typecraft-neovim-02-neo-tree]

[^typecraft-neovim-02-neo-tree]: [typecraft: A BEAUTIFUL neovim config with Lazy - EP 2 - Neo-tree](https://www.youtube.com/watch?v=4zyZ3sw_ulc&list=PLsz00TDipIffreIaUNk64KxTIkQaGguqn&index=2&t=150s)

Create and open `neotree.lua` in nvim.

```text
:e ~/.config/nvim/lua/plugins/neotree.lua
```

Add Neo-tree setup and some default parsers to `neotree.lua`

```lua
return {
  "nvim-neo-tree/neo-tree.nvim",
  branch = "v3.x",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvim-tree/nvim-web-devicons",
    "MunifTanjim/nui.nvim",
  },
  lazy = false, -- neo-tree will lazily load itself
  config = function()
    vim.keymap.set('n', '<C-n>', ':Neotree filesystem reveal left<CR>', {})
  end
}
```

To add new files and directories, type `a` while Neo-tree has focus.


### Mason, mason-lspconfig, & nvim-lspconfig

First Mason LSP Install Results

| Inst. | LSP                  | Error |
| ----- | -------------------- | ----- |
| ❌    | awk-language-server  | npm failed with exit code - and signal -. Could not find executable "npm" in PATH. |
| ❌    | bash-language-server | npm failed with exit code - and signal -. Could not find executable "npm" in PATH. |
| ✅    | marksman             | &nbsp; |
| ❌    | sqls                 | go failed with exit code - and signal -. Could not find executable "go" in PATH.   |
| ❌    | vim-language-server  | npm failed with exit code - and signal -. Could not find executable "npm" in PATH. |
| ✅    | lua-language-server  | &nbsp; |
| ✅    | python-lsp-server    | &nbsp; |
| ❌    | ruby-lsp             | gem failed with exit code 1 and signal 0.<br/>ERROR:  Error installing ruby-lsp: sorbet-runtime requires Ruby version >= 2.7.0. The current ruby version is 2.6.10.210.<br/>ERROR:  Error installing ruby-lsp-rails:	sorbet-runtime requires Ruby version >= 2.7.0. The current ruby version is 2.6.10.210. |


Installed `npm` with `brew install npm` to fix `awk_ls`, `bashls`, and `vimls`.
Installed `go` with `brew install go` to fix `sqls`.

See [Mason LSP Install Triage](https://github.com/blitterated/dotfiles/wiki/Mason-LSP-Install-Triage) for details.











