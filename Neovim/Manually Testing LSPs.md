# Manual Testing

## Enable the isolated environment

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

Change into the new global config root to avoid using the system's global config root.

```sh
cd "${MISE_GLOBAL_CONFIG_ROOT}"
```


## Test lua-ls


```sh
mise x lua_ls -- lua-language-server
```

```sh
coproc LUA_LS { mise x lua_ls -- lua-language-server }
echo 'print("Hello, World!")' >&${LUA_LS[1]}
read LSP_RESPONSE <&${LUA_LS[0]}
echo $LSP_RESPONSE
```
