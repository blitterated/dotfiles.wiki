# Run Lua code in the shell using Neovim's runtime

This is not _"run lua code in a terminal prompt inside of Neovim."_
It is instead _"run lua code from an actual shell prompt using Neovim's Lua runtime."_

Why run Lua code this way?
I want programmatic access to Neovim configuration settings from the shell for automation purposes.


## Fetch Neovim configuration settings within Neovim

...using Lua in Command Mode.

Neovim configuration directory:

```lua
lua =vim.fn.stdpath('config')
```

Neovim ancestor directory for sub-installations:

```lua
lua =vim.fn.stdpath('data')
```


## Fetch Neovim configuration settings from a shell prompt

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


## Setup mise Environment Variables for Isolation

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


## References

* [How do you run a Lua function from the Neovim command line?](https://vi.stackexchange.com/questions/46097/how-do-you-run-a-lua-function-from-the-neovim-command-line/46099#46099)


### Help Text from `nvim --help`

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


### Help Text from `:help startup-options`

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

