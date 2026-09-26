# Neovim 0.12 and mise Update installed LSPs

## Set up the environment

```sh
eval "$(nvmise setup)"
cd "${MISE_GLOBAL_CONFIG_ROOT}"
```


## List the installed LSPs

```sh
mise ls
```

```text
Tool                            Version            Source                                Requested
aqua:LuaLS/lua-language-server  3.19.1 (missing)   ~/.config/nvim/mise/config/mise.toml  latest
aqua:koalaman/shellcheck        0.11.0 (missing)   ~/.config/nvim/mise/config/mise.toml  latest
bashls                          5.6.0
go:mvdan.cc/sh/v3/cmd/shfmt     3.14.1 (missing)   ~/.config/nvim/mise/config/mise.toml  latest
lua_ls                          3.19.1
node                            24.16.0 (missing)  ~/.config/nvim/mise/config/mise.toml  24.16.0
npm:awk-language-server         0.10.6 (missing)   ~/.config/nvim/mise/config/mise.toml  latest
npm:bash-language-server        5.6.0 (missing)    ~/.config/nvim/mise/config/mise.toml  latest
npm:prettier                    3.9.6 (missing)    ~/.config/nvim/mise/config/mise.toml  latest
npm:prettier-plugin-awk         0.4.0 (missing)    ~/.config/nvim/mise/config/mise.toml  latest
```


## Update all the LSPs installed by Neovim+mise

```sh
mise upgrade
```
