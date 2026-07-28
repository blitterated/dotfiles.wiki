# Neovim 0.12 Migration

## TODO

### Migration

* Config Files
  * ⏳ Migrate LSPs
    * awk_ls
    * bashls
    * ✅ lua_ls
    * marksman
    * pylsp
    * sqls
    * vimls
  * ✅ Integrate mise
  * ✅ Run line number colors after plugins
  * ✅ Migrate Treesitter and parsers
* ✅ Line Numbers
  * ✅ Relative line number colors
  * ✅ Hybrid line numbers


### Triage

* Why mvim-web-devicons doesn’t load correctly


## Post 0.12 Migration

### Add plugins

   * Which-key.nvim
   * vim-biscuits


### Enable UI2

```lua
require(‘vim._core.ui2’).enable({})
```


## Find a better way to insert emojis besides yank & paste

✅❌⏳
