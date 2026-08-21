# Playing Around with Flyline settings

Links:

* [flyline repo](https://github.com/HalFrgrd/flyline)
* [flyline examples](https://github.com/HalFrgrd/flyline/tree/master/examples)

## Cursor

```sh
flyline set-cursor --backend flyline --style "#33ccff" --effect fade --effect-easing in-out-sine --interpolate-easing out-elastic --interpolate 2
```

```sh
flyline set-cursor --backend flyline --style "#33ccff" --effect fade --effect-easing in-out-elastic --interpolate-easing out-elastic --interpolate 1.33
```

```sh
flyline set-cursor --backend flyline --style "#ff007f" --effect none --interpolate-easing out-elastic --interpolate 3
```

```sh
flyline set-cursor --backend flyline --style "#ff007f" --effect none --interpolate-easing out-bounce --interpolate 1.33
```


## Prompt

### Final Prompt

Rewrite prompt with timestamp after entering a command.

```sh
PS1_FINAL='[\D{%H:%M:%s}]> '
```


### Dynamic Prompt

Show realtime clock on right side of terminal prompt.

```sh
RPS1='\e[01;32m\t\e[0m'
```


### Keybinds

```sh
flyline key bind Ctrl+p always=clearBuffer+prevHistoryEntry
flyline key bind Ctrl+n always=clearBuffer+nextHistoryEntry
flyline key bind Ctrl+b always=moveLeft
flyline key bind Ctrl+f always=moveRight
```


## Resources

[Hack the Clown: This Shell Plugin Has Features I've Never Seen Before](https://www.youtube.com/watch?v=S_7Ar1En4Bs)
