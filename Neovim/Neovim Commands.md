# Neovim Commands

* Neovim
* Lazy
* Telescope
* Tree-Sitter
* Neo-Tree
* Lua


## Neovim

| Command/Key | Key mapping | Description |
| ----------- | ----------- | ----------- |
| `:setf bash` | &nbsp; | Sets the filetype/programming language of the file in the buffer to `bash` |


## Lazy.nvim

| Command/Key | Key mapping | Description |
| ----------- | ----------- | ----------- |
| `:Lazy` | &nbsp; | Opens the Lazy.nvim GUI (`q` to exit) |


## Telescope

| Command/Key | Key mapping | Description |
| ----------- | ----------- | ----------- |
| `builtin.find_files` | `Ctrl-p`    | Opens find file dialog |
| `builtin.live_grep`  | `leader fg` | Starts live grep |


## Treesitter

| Command/Key | Key mapping | Description |
| ----------- | ----------- | ----------- |
| `TS`        | &nbsp;      | The Treesitter command |
| `TSUpdate`  | &nbsp;      | Update Treesitter itself |
| `TSInstall` | &nbsp;      | Install parsers |


## NeoTree

| Command/Key | Key mapping | Description |
| ----------- | ----------- | ----------- |
| `Neotree filesystem reveal right` | &nbsp;    | Show filesystem tree on right side " |
| `Neotree filesystem reveal left`  | `Ctrl-n`  | Show filesystem tree on left side " |
| `Neotree buffers reveal float`    | `<ldr>bf` | Show floating
| `Neotree XYZ`    | `` |  |







## Neovim

`*` in Normal Mode to search for word under cursor. `n` & `<S-n>` to move forward and back through matches.

`:reg` to show what is in registers.

* `" + <reg> + y` to yank into a register.
* `" + <reg> + p` to paste from a register.
* `*` and `+` registers are both system clipboard registers.
    * `"*y` yanks into the system clipboard.
    * `"*p` pastes from the system clipboard.
* `%` register always has the name of the currently open file in it.
    * `:let @+=@%` copies the name of the currenly open file into the system clipboard.


## Tips

### Lazy

Reload Neovim config and test with the `:Lazy` command[^typecraft-neovim-01-lazy-command].
Also run `:checkhealth lazy` and see what it says[^lazy-nvim-install-checkhealth].

[^typecraft-neovim-01-lazy-command]: [typecraft: From 0 to IDE in NEOVIM from scratch - EP 1 - Lazy command](https://www.youtube.com/watch?v=zHTeCSVAFNY&list=PLsz00TDipIffreIaUNk64KxTIkQaGguqn&index=1&t=455s)

[^lazy-nvim-install-checkhealth]: [lazy.nvim Installation](https://lazy.folke.io/installation)


### LSP

* `K` in Normal Mode to show Warnings or Errors.
   * Also known as "hover".
   * Usage
      * Navigate the cursor to line with a warning or error showing in the left gutter, `W` or `E` respectively.
      * Type `Shift-k`
      * A hovering window will pop up with the message
         * __NOTE:__ this will be a borderless window and look like some text was overwritten unless you configure a border.

### Telescope

Fuzzy find files with `<C-p>`.

    `vim.keymap.set('n', '<C-p>', builtin.find_files, {})`

Search through files with `<leader>fg`.

    `vim.keymap.set('n', '<leader>fg', builtin.live_grep, {})`

### Tree-Sitter

The `:TSInstall` command can be used to install parsers on the fly.

### Neo-Tree

To add new files and directories, type `a` while Neo-tree has focus.


