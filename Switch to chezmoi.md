# Switch to chezmoi for dotfile management

I'm currently using Gnu Stow as a dotfile manager. It's good, but it's more of a binary link farm manager than a dotfile manager. The requirement for Perl isn't my cup of tea, either, There's too many good Rust utilities these days.

__TODO:__ Fix broken diagram link below:
[draw.io diagram of my chezmoi files logical layout](https://app.diagrams.net/#Dchezmoi.drawio#%7B%22pageId%22%3A%22ci5Le24RlF80pCQE450K%22%7D).

## Commit and push local changes in the dotfiles repo

### Check on `git status`

```sh
git status
```

```text
On branch main
Your branch is ahead of 'origin/main' by 4 commits.
  (use "git push" to publish your local commits)

Changes not staged for commit:
  (use "git add <file>..." to update what will be committed)
  (use "git restore <file>..." to discard changes in working directory)
        modified:   nvim/.config/nvim/init.lua
        modified:   nvim/.config/nvim/lazy-lock.json
        modified:   zsh/.zshrc

Untracked files:
  (use "git add <file>..." to include in what will be committed)
        __lib/
        nvim/.config/nvim/lua/linenumber-colors.lua
        nvim/.config/nvim/lua/plugins/lsp-config.lua

no changes added to commit (use "git add" and/or "git commit -a")
```


### Check the dates on modified and untracked files

```sh
ls -l nvim/.config/nvim/init.lua
```

```text
.rw-r--r--@ 665 blitterated  6 Jun 00:01   nvim/.config/nvim/init.lua
```

```sh
ls -l nvim/.config/nvim/lazy-lock.json
```

```text
.rw-r--r--@ 1.2k blitterated  7 Jun 15:27   nvim/.config/nvim/lazy-lock.json
```

```sh
ls -l nvim/.config/nvim/lua/linenumber-colors.lua
```

```text
.rw-r--r--@ 162 blitterated  5 Jun 23:48   nvim/.config/nvim/lua/linenumber-colors.lua
```

```sh
ls -l nvim/.config/nvim/lua/plugins/lsp-config.lua
```

```text
.rw-r--r--@ 605 blitterated  7 Jun 15:27   nvim/.config/nvim/lua/plugins/lsp-config.lua
```

```sh
ls -l zsh/.zshrc
```

```text
.rw-r--r--@ 3.3k blitterated 10 Jun 00:42   zsh/.zshrc
```

Here they are in order.

| Date       | Time  | File                                           |
| ---------- | ----- | ---------------------------------------------- |
| 06/05/2025 | 23:48 | `nvim/.config/nvim/lua/linenumber-colors.lua`  |
| 06/06/2025 | 00:01 | `nvim/.config/nvim/init.lua`                   |
| 06/07/2025 | 15:27 | `nvim/.config/nvim/lazy-lock.json`             |
| 06/07/2025 | 15:27 | `nvim/.config/nvim/lua/plugins/lsp-config.lua` |
| 06/10/2025 | 00:42 | `zsh/.zshrc`                                   |


## Iterate towards replacing links with dotfiles

### Search for links to the dotfiles repo from the home directory

It took a while with Gnu `find`, so I also tried timing it.

```sh
time find $HOME -type l -exec ls -l {} \; | grep '.dotfiles/'
```

```text
lrwxr-xr-x@ 1 blitterated  staff  30 May 18 18:32 ./.config/nvim -> ../.dotfiles/nvim/.config/nvim
lrwxr-xr-x@ 1 blitterated  staff  43 May 18 18:37 ./.config/starship.toml -> ../.dotfiles/starship/.config/starship.toml
lrwxr-xr-x@ 1 blitterated  staff  21 May 18 18:38 ./.gemrc -> .dotfiles/ruby/.gemrc
lrwxr-xr-x@ 1 blitterated  staff  25 May 18 18:43 ./.tmux.conf -> .dotfiles/tmux/.tmux.conf
lrwxr-xr-x@ 1 blitterated  staff  22 May 18 18:25 ./.bashrc -> .dotfiles/bash/.bashrc
lrwxr-xr-x@ 1 blitterated  staff  20 May 18 18:28 ./.zshrc -> .dotfiles/zsh/.zshrc
lrwxr-xr-x@ 1 blitterated  staff  34 May 18 22:01 ./.zsh_local -> .dotfiles/zsh_local.mac/.zsh_local
lrwxr-xr-x@ 1 blitterated  staff  23 May 18 18:28 ./.zprofile -> .dotfiles/zsh/.zprofile
lrwxr-xr-x@ 1 blitterated  staff  36 May 18 21:45 ./.bash_local -> .dotfiles/bash_local.mac/.bash_local
lrwxr-xr-x@ 1 blitterated  staff  31 May 18 18:30 ./.gitignore_global -> .dotfiles/git/.gitignore_global
lrwxr-xr-x@ 1 blitterated  staff  20 May 18 18:44 ./.vimrc -> .dotfiles/vim/.vimrc
lrwxr-xr-x@ 1 blitterated  staff  21 May 18 18:38 ./.pryrc -> .dotfiles/ruby/.pryrc
lrwxr-xr-x@ 1 blitterated  staff  28 May 18 18:25 ./.bash_profile -> .dotfiles/bash/.bash_profile
lrwxr-xr-x@ 1 blitterated  staff  22 May 18 18:44 ./.psqlrc -> .dotfiles/psql/.psqlrc
lrwxr-xr-x@ 1 blitterated  staff  24 May 18 18:30 ./.gitconfig -> .dotfiles/git/.gitconfig
lrwxr-xr-x@ 1 blitterated  staff  18 May 18 18:44 ./.bcrc -> .dotfiles/bc/.bcrc

find . -type l -exec ls -l {} \;
35.04s user
84.79s system
41% cpu
4:50.30 total

grep '.dotfiles/'
0.22s user
0.15s system
0% cpu
4:50.30 total
```

Here's the results in table form

| Type  | Link                      | Target                                       |
| ----- | ------------------------- | -------------------------------------------- |
| File  | `~/.bash_local`           | `~/.dotfiles/bash_local.mac/.bash_local`     |
| File    | `~/.bash_profile`         | `~/.dotfiles/bash/.bash_profile`             |
| File    | `~/.bashrc`               | `~/.dotfiles/bash/.bashrc`                   |
| File    | `~/.bcrc`                 | `~/.dotfiles/bc/.bcrc`                       |
| Dir     | `~/.config/nvim`          | `~/.dotfiles/nvim/.config/nvim`              |
| File    | `~/.config/starship.toml` | `~/.dotfiles/starship/.config/starship.toml` |
| File    | `~/.gemrc`                | `~/.dotfiles/ruby/.gemrc`                    |
| File    | `~/.gitconfig`            | `~/.dotfiles/git/.gitconfig`                 |
| File    | `~/.gitignore_global`     | `~/.dotfiles/git/.gitignore_global`          |
| File    | `~/.pryrc`                | `~/.dotfiles/ruby/.pryrc`                    |
| File    | `~/.psqlrc`               | `~/.dotfiles/psql/.psqlrc`                   |
| File    | `~/.tmux.conf`            | `~/.dotfiles/tmux/.tmux.conf`                |
| File    | `~/.vimrc`                | `~/.dotfiles/vim/.vimrc`                     |
| File    | `~/.zprofile`             | `~/.dotfiles/zsh/.zprofile`                  |
| File    | `~/.zsh_local`            | `~/.dotfiles/zsh_local.mac/.zsh_local`       |
| File    | `~/.zshrc`                | `~/.dotfiles/zsh/.zshrc`                     |



### Get dotfile links into into a bash array

```sh
dotlinks=( '.bash_local' '.bash_profile' '.bashrc' '.bcrc' '.config/nvim' '.config/starship.toml'
           '.gemrc' '.gitconfig' '.gitignore_global' '.pryrc' '.psqlrc' '.tmux.conf' '.vimrc'
           '.zprofile' '.zsh_local' '.zshrc' )
```

Try out the array.

```sh
echo "${dotlinks[@]}"
```

```text
.bash_local .bash_profile .bashrc .bcrc .config/nvim .config/starship.toml .gemrc .gitconfig .gitignore_global .pryrc .psqlrc .tmux.conf .vimrc .zprofile .zsh_local .zshrc
```

Try out listing the array.

```sh
for link in "${dotlinks[@]}"; do echo "\"${link}\""; done
```

```text
".bash_local"
".bash_profile"
".bashrc"
".bcrc"
".config/nvim"
".config/starship.toml"
".gemrc"
".gitconfig"
".gitignore_global"
".pryrc"
".psqlrc"
".tmux.conf"
".vimrc"
".zprofile"
".zsh_local"
".zshrc"
```

### Transform source and target paths

#### Look up paths to link targets

```sh
for link in "${dotlinks[@]}"; do
  local target=$(readlink "$HOME/$link")
  echo "\"~/${link}\" -> "\"${target}\"
done
```

```text
"~/.bash_local" -> ".dotfiles/bash_local.mac/.bash_local"
"~/.bash_profile" -> ".dotfiles/bash/.bash_profile"
"~/.bashrc" -> ".dotfiles/bash/.bashrc"
"~/.bcrc" -> ".dotfiles/bc/.bcrc"
"~/.config/nvim" -> "../.dotfiles/nvim/.config/nvim"
"~/.config/starship.toml" -> "../.dotfiles/starship/.config/starship.toml"
"~/.gemrc" -> ".dotfiles/ruby/.gemrc"
"~/.gitconfig" -> ".dotfiles/git/.gitconfig"
"~/.gitignore_global" -> ".dotfiles/git/.gitignore_global"
"~/.pryrc" -> ".dotfiles/ruby/.pryrc"
"~/.psqlrc" -> ".dotfiles/psql/.psqlrc"
"~/.tmux.conf" -> ".dotfiles/tmux/.tmux.conf"
"~/.vimrc" -> ".dotfiles/vim/.vimrc"
"~/.zprofile" -> ".dotfiles/zsh/.zprofile"
"~/.zsh_local" -> ".dotfiles/zsh_local.mac/.zsh_local"
"~/.zshrc" -> ".dotfiles/zsh/.zshrc"
```


#### Generate full path to target

Looks like the path returned by `readLink` returns the path relative to the target fromt the soft link file.
Scrape off everything from the start of the target path up to and including `.dotfiles/`, and then stitch together a full path to the file.

```sh
for link in "${dotlinks[@]}"; do
  local target="${HOME}/.dotfiles/$(readlink "$HOME/$link" | gsed -E -e "s/^.*?\.dotfiles\///")"
  echo "\"~/${link}\" -> "\"${target}\"
done
```

```text
"~/.bash_local" -> "/Users/blitterated/.dotfiles/bash_local.mac/.bash_local"
"~/.bash_profile" -> "/Users/blitterated/.dotfiles/bash/.bash_profile"
"~/.bashrc" -> "/Users/blitterated/.dotfiles/bash/.bashrc"
"~/.bcrc" -> "/Users/blitterated/.dotfiles/bc/.bcrc"
"~/.config/nvim" -> "/Users/blitterated/.dotfiles/nvim/.config/nvim"
"~/.config/starship.toml" -> "/Users/blitterated/.dotfiles/starship/.config/starship.toml"
"~/.gemrc" -> "/Users/blitterated/.dotfiles/ruby/.gemrc"
"~/.gitconfig" -> "/Users/blitterated/.dotfiles/git/.gitconfig"
"~/.gitignore_global" -> "/Users/blitterated/.dotfiles/git/.gitignore_global"
"~/.pryrc" -> "/Users/blitterated/.dotfiles/ruby/.pryrc"
"~/.psqlrc" -> "/Users/blitterated/.dotfiles/psql/.psqlrc"
"~/.tmux.conf" -> "/Users/blitterated/.dotfiles/tmux/.tmux.conf"
"~/.vimrc" -> "/Users/blitterated/.dotfiles/vim/.vimrc"
"~/.zprofile" -> "/Users/blitterated/.dotfiles/zsh/.zprofile"
"~/.zsh_local" -> "/Users/blitterated/.dotfiles/zsh_local.mac/.zsh_local"
"~/.zshrc" -> "/Users/blitterated/.dotfiles/zsh/.zshrc"
```


#### View full file path in Markdown table

Dump the above in a Markdown table.

```sh
echo '| Source | Target |'
echo '| ------ | ------ |'
for link in "${dotlinks[@]}"; do
  local target="${HOME}/.dotfiles/$(readlink "$HOME/$link" | gsed -E -e "s/^.*?\.dotfiles\///")"
  echo "| \`~/${link}\` | \`${target}\` |"
done
```

| Source | Target |
| ------ | ------ |
| `~/.bash_local` | `/Users/blitterated/.dotfiles/bash_local.mac/.bash_local` |
| `~/.bash_profile` | `/Users/blitterated/.dotfiles/bash/.bash_profile` |
| `~/.bashrc` | `/Users/blitterated/.dotfiles/bash/.bashrc` |
| `~/.bcrc` | `/Users/blitterated/.dotfiles/bc/.bcrc` |
| `~/.config/nvim` | `/Users/blitterated/.dotfiles/nvim/.config/nvim` |
| `~/.config/starship.toml` | `/Users/blitterated/.dotfiles/starship/.config/starship.toml` |
| `~/.gemrc` | `/Users/blitterated/.dotfiles/ruby/.gemrc` |
| `~/.gitconfig` | `/Users/blitterated/.dotfiles/git/.gitconfig` |
| `~/.gitignore_global` | `/Users/blitterated/.dotfiles/git/.gitignore_global` |
| `~/.pryrc` | `/Users/blitterated/.dotfiles/ruby/.pryrc` |
| `~/.psqlrc` | `/Users/blitterated/.dotfiles/psql/.psqlrc` |
| `~/.tmux.conf` | `/Users/blitterated/.dotfiles/tmux/.tmux.conf` |
| `~/.vimrc` | `/Users/blitterated/.dotfiles/vim/.vimrc` |
| `~/.zprofile` | `/Users/blitterated/.dotfiles/zsh/.zprofile` |
| `~/.zsh_local` | `/Users/blitterated/.dotfiles/zsh_local.mac/.zsh_local` |
| `~/.zshrc` | `/Users/blitterated/.dotfiles/zsh/.zshrc` |


#### Separate link filename from path and use `$HOME` instead of `~`

Switch from using `~` to `${HOME}` for the link's full path.
Also, separate the path from the filename.

```sh
echo '| Source Path | Source Filename | Target Full Path |'
echo '| ------ | ------ | ------ |'
for link in "${dotlinks[@]}"; do
  local source="${HOME}/${link}"
  local source_path="$(dirname "${source}")"
  local source_filename="$(basename "${source}")"
  local target="${HOME}/.dotfiles/$(readlink "$HOME/$link" | gsed -E -e "s/^.*?\.dotfiles\///")"
  echo "| \`${source_path}\` | \`${source_filename}\` | \`${target}\` |"
done
```

| Source Path | Source Filename | Target Full Path |
| ------ | ------ | ------ |
| `/Users/blitterated` | `.bash_local` | `/Users/blitterated/.dotfiles/bash_local.mac/.bash_local` |
| `/Users/blitterated` | `.bash_profile` | `/Users/blitterated/.dotfiles/bash/.bash_profile` |
| `/Users/blitterated` | `.bashrc` | `/Users/blitterated/.dotfiles/bash/.bashrc` |
| `/Users/blitterated` | `.bcrc` | `/Users/blitterated/.dotfiles/bc/.bcrc` |
| `/Users/blitterated/.config` | `nvim` | `/Users/blitterated/.dotfiles/nvim/.config/nvim` |
| `/Users/blitterated/.config` | `starship.toml` | `/Users/blitterated/.dotfiles/starship/.config/starship.toml` |
| `/Users/blitterated` | `.gemrc` | `/Users/blitterated/.dotfiles/ruby/.gemrc` |
| `/Users/blitterated` | `.gitconfig` | `/Users/blitterated/.dotfiles/git/.gitconfig` |
| `/Users/blitterated` | `.gitignore_global` | `/Users/blitterated/.dotfiles/git/.gitignore_global` |
| `/Users/blitterated` | `.pryrc` | `/Users/blitterated/.dotfiles/ruby/.pryrc` |
| `/Users/blitterated` | `.psqlrc` | `/Users/blitterated/.dotfiles/psql/.psqlrc` |
| `/Users/blitterated` | `.tmux.conf` | `/Users/blitterated/.dotfiles/tmux/.tmux.conf` |
| `/Users/blitterated` | `.vimrc` | `/Users/blitterated/.dotfiles/vim/.vimrc` |
| `/Users/blitterated` | `.zprofile` | `/Users/blitterated/.dotfiles/zsh/.zprofile` |
| `/Users/blitterated` | `.zsh_local` | `/Users/blitterated/.dotfiles/zsh_local.mac/.zsh_local` |
| `/Users/blitterated` | `.zshrc` | `/Users/blitterated/.dotfiles/zsh/.zshrc` |


### Test copying target files and directories

Most of the dotfile links created by `stow` point at a file. However, Neovim's configuration files are pointed to with a directory link.

Create a test folder for `cp` tests.

```sh
mkdir test_cp && cd $_
```


#### Directory links

Test out a recursive copy to a test folder.

```sh
cp -r ~/.dotfiles/nvim/.config/nvim .
tree
```

```text
nvim
├── init.lua
├── lazy-lock.json
└── lua
    ├── config
    │   └── lazy.lua
    ├── linenumber-colors.lua
    ├── plugins
    │   ├── catppuccin.lua
    │   ├── lsp-config.lua
    │   ├── lualine.lua
    │   ├── neotree.lua
    │   ├── telescope.lua
    │   └── treesitter.lua
    └── vim-options.lua
```


#### File links

Can we use the same `cp -r` command as above to copy files? This would avoid needing a decision branch in `bash`.

```sh
cp -r ~/.dotfiles/bc/.bcrc .
tree -a
```

```text
.bcrc
nvim
├── init.lua
├── lazy-lock.json
└── lua
    ├── config
    │   └── lazy.lua
    ├── linenumber-colors.lua
    ├── plugins
    │   ├── catppuccin.lua
    │   ├── lsp-config.lua
    │   ├── lualine.lua
    │   ├── neotree.lua
    │   ├── telescope.lua
    │   └── treesitter.lua
    └── vim-options.lua
```


#### Double check generating `rm` and `cp` commands

```sh
echo "| Delete link | Copy dotfiles |"
echo "| ----------- | ------------- |"
for link in "${dotlinks[@]}"; do
  local source="${HOME}/${link}"
  local source_path="$(dirname "${source}")"
  local target="${HOME}/.dotfiles/$(readlink "$HOME/$link" | gsed -E -e "s/^.*?\.dotfiles\///")"

  local rm_cmd="rm \"${source}\""
  local cp_cmd="cp -r \"${target}\" \"${source_path}\""

  echo "| ${rm_cmd} | ${cp_cmd} |"
done
```

| Delete link | Copy dotfiles |
| ----------- | ------------- |
| rm "/Users/blitterated/.bash_local" | cp -r "/Users/blitterated/.dotfiles/bash_local.mac/.bash_local" "/Users/blitterated" |
| rm "/Users/blitterated/.bash_profile" | cp -r "/Users/blitterated/.dotfiles/bash/.bash_profile" "/Users/blitterated" |
| rm "/Users/blitterated/.bashrc" | cp -r "/Users/blitterated/.dotfiles/bash/.bashrc" "/Users/blitterated" |
| rm "/Users/blitterated/.bcrc" | cp -r "/Users/blitterated/.dotfiles/bc/.bcrc" "/Users/blitterated" |
| rm "/Users/blitterated/.config/nvim" | cp -r "/Users/blitterated/.dotfiles/nvim/.config/nvim" "/Users/blitterated/.config" |
| rm "/Users/blitterated/.config/starship.toml" | cp -r "/Users/blitterated/.dotfiles/starship/.config/starship.toml" "/Users/blitterated/.config" |
| rm "/Users/blitterated/.gemrc" | cp -r "/Users/blitterated/.dotfiles/ruby/.gemrc" "/Users/blitterated" |
| rm "/Users/blitterated/.gitconfig" | cp -r "/Users/blitterated/.dotfiles/git/.gitconfig" "/Users/blitterated" |
| rm "/Users/blitterated/.gitignore_global" | cp -r "/Users/blitterated/.dotfiles/git/.gitignore_global" "/Users/blitterated" |
| rm "/Users/blitterated/.pryrc" | cp -r "/Users/blitterated/.dotfiles/ruby/.pryrc" "/Users/blitterated" |
| rm "/Users/blitterated/.psqlrc" | cp -r "/Users/blitterated/.dotfiles/psql/.psqlrc" "/Users/blitterated" |
| rm "/Users/blitterated/.tmux.conf" | cp -r "/Users/blitterated/.dotfiles/tmux/.tmux.conf" "/Users/blitterated" |
| rm "/Users/blitterated/.vimrc" | cp -r "/Users/blitterated/.dotfiles/vim/.vimrc" "/Users/blitterated" |
| rm "/Users/blitterated/.zprofile" | cp -r "/Users/blitterated/.dotfiles/zsh/.zprofile" "/Users/blitterated" |
| rm "/Users/blitterated/.zsh_local" | cp -r "/Users/blitterated/.dotfiles/zsh_local.mac/.zsh_local" "/Users/blitterated" |
| rm "/Users/blitterated/.zshrc" | cp -r "/Users/blitterated/.dotfiles/zsh/.zshrc" "/Users/blitterated" |

Looks good!


## Replace the Links

### Capture listing of current linked dotfiles

```sh
dotlinks=( '.bash_local' '.bash_profile' '.bashrc' '.bcrc' '.config/nvim' '.config/starship.toml'
           '.gemrc' '.gitconfig' '.gitignore_global' '.pryrc' '.psqlrc' '.tmux.conf' '.vimrc'
           '.zprofile' '.zsh_local' '.zshrc' )

ls -la $dotlinks[@]
```

```text
lrwxr-xr-x@ - blitterated 18 May 21:45 .bash_local -> .dotfiles/bash_local.mac/.bash_local
lrwxr-xr-x@ - blitterated 18 May 18:25 .bash_profile -> .dotfiles/bash/.bash_profile
lrwxr-xr-x@ - blitterated 18 May 18:25 .bashrc -> .dotfiles/bash/.bashrc
lrwxr-xr-x@ - blitterated 18 May 18:44 .bcrc -> .dotfiles/bc/.bcrc
lrwxr-xr-x@ - blitterated 18 May 18:38 .gemrc -> .dotfiles/ruby/.gemrc
lrwxr-xr-x@ - blitterated 18 May 18:30 .gitconfig -> .dotfiles/git/.gitconfig
lrwxr-xr-x@ - blitterated 18 May 18:30 .gitignore_global -> .dotfiles/git/.gitignore_global
lrwxr-xr-x@ - blitterated 18 May 18:38 .pryrc -> .dotfiles/ruby/.pryrc
lrwxr-xr-x@ - blitterated 18 May 18:44 .psqlrc -> .dotfiles/psql/.psqlrc
lrwxr-xr-x@ - blitterated 18 May 18:43 .tmux.conf -> .dotfiles/tmux/.tmux.conf
lrwxr-xr-x@ - blitterated 18 May 18:44 .vimrc -> .dotfiles/vim/.vimrc
lrwxr-xr-x@ - blitterated 18 May 18:28 .zprofile -> .dotfiles/zsh/.zprofile
lrwxr-xr-x@ - blitterated 18 May 22:01 .zsh_local -> .dotfiles/zsh_local.mac/.zsh_local
lrwxr-xr-x@ - blitterated 18 May 18:28 .zshrc -> .dotfiles/zsh/.zshrc
lrwxr-xr-x@ - blitterated 18 May 18:37 .config/starship.toml -> ../.dotfiles/starship/.config/starship.toml

.config/nvim:
drwxr-xr-x@    - blitterated 18 May 18:31 ..
drwxr-xr-x@    - blitterated  5 Jun 23:59 lua
lrwxr-xr-x@    - blitterated 18 May 18:32 . -> ../.dotfiles/nvim/.config/nvim
.rw-r--r--@  665 blitterated  6 Jun 00:01 init.lua
.rw-r--r--@ 1.2k blitterated  7 Jun 15:27 lazy-lock.json
```



### Execute Replacement
```sh
cat << EOF > replace_stow_links.sh
#!/bin/bash

replace_stow_links ()
{
  # The dotfile links to be replaced
  dotlinks=( '.bash_local' '.bash_profile' '.bashrc' '.bcrc' '.config/nvim' '.config/starship.toml'
             '.gemrc' '.gitconfig' '.gitignore_global' '.pryrc' '.psqlrc' '.tmux.conf' '.vimrc'
             '.zprofile' '.zsh_local' '.zshrc' )

  # Backup directory for current link files
  dead_dots="${HOME}/.dead_dots"
  mkdir -p "${dead_dots}"

  # Iterate dotfile links, backup, and replace them.
  for link in "${dotlinks[@]}"; do
    local source_link="${HOME}/${link}"
    local source_path="$(dirname "${source_link}")"
    local target="${HOME}/.dotfiles/$(readlink "$HOME/$link" | gsed -E -e "s/^.*?\.dotfiles\///")"

    cp -P "${source_link}" "${dead_dots}"

    echo
    echo "Replacing \"${source_link}\" with \"${target}\""

    rm "${source_link}"
    cp -r "${target}" "${source_path}"
  done
}
EOF

chmod +x replace_stow_links.sh

./replace_stow_links.sh
```


### Final check

```sh
dotlinks=( '.bash_local' '.bash_profile' '.bashrc' '.bcrc' '.config/nvim' '.config/starship.toml'
           '.gemrc' '.gitconfig' '.gitignore_global' '.pryrc' '.psqlrc' '.tmux.conf' '.vimrc'
           '.zprofile' '.zsh_local' '.zshrc' )

ls -la $dotlinks[@]
```

```text
.rw-r--r--@ 1.6k blitterated  6 Jul 17:14 .bash_local
.rw-r--r--@   76 blitterated  6 Jul 17:14 .bash_profile
.rw-r--r--@ 2.6k blitterated  6 Jul 17:14 .bashrc
.rw-r--r--@  114 blitterated  6 Jul 17:14 .bcrc
.rw-r--r--@   51 blitterated  6 Jul 17:14 .gemrc
.rw-r--r--@  115 blitterated  6 Jul 17:14 .gitconfig
.rw-r--r--@   24 blitterated  6 Jul 17:14 .gitignore_global
.rw-r--r--@   66 blitterated  6 Jul 17:14 .pryrc
.rw-r--r--@  987 blitterated  6 Jul 17:14 .psqlrc
.rw-r--r--@ 1.8k blitterated  6 Jul 17:14 .tmux.conf
.rw-r--r--@ 2.5k blitterated  6 Jul 17:14 .vimrc
.rw-r--r--@    0 blitterated  6 Jul 17:14 .zprofile
.rw-r--r--@ 2.1k blitterated  6 Jul 17:14 .zsh_local
.rw-r--r--@ 2.2k blitterated  6 Jul 17:14 .zshrc
.rw-r--r--@ 3.8k blitterated  6 Jul 17:14 .config/starship.toml

.config/nvim:
drwxr-xr-x@    - blitterated  6 Jul 17:14 .
drwx------     - blitterated  6 Jul 17:14 ..
drwxr-xr-x@    - blitterated  6 Jul 17:14 lua
.rw-r--r--@  665 blitterated  6 Jul 17:14 init.lua
.rw-r--r--@ 1.2k blitterated  6 Jul 17:14 lazy-lock.json
```

Double check `~/.config/nvim`

```sh
tree -a .config/nvim
```

```text
drwxr-xr-x@    - blitterated  6 Jul 17:14 .config/nvim
.rw-r--r--@  665 blitterated  6 Jul 17:14 ├── init.lua
.rw-r--r--@ 1.2k blitterated  6 Jul 17:14 ├── lazy-lock.json
drwxr-xr-x@    - blitterated  6 Jul 17:14 └── lua
drwxr-xr-x@    - blitterated  6 Jul 17:14     ├── config
.rw-r--r--@ 1.3k blitterated  6 Jul 17:14     │   └── lazy.lua
.rw-r--r--@  162 blitterated  6 Jul 17:14     ├── linenumber-colors.lua
drwxr-xr-x@    - blitterated  6 Jul 17:14     ├── plugins
.rw-r--r--@  155 blitterated  6 Jul 17:14     │   ├── catppuccin.lua
.rw-r--r--@  605 blitterated  6 Jul 17:14     │   ├── lsp-config.lua
.rw-r--r--@  162 blitterated  6 Jul 17:14     │   ├── lualine.lua
.rw-r--r--@  413 blitterated  6 Jul 17:14     │   ├── neotree.lua
.rw-r--r--@  303 blitterated  6 Jul 17:14     │   ├── telescope.lua
.rw-r--r--@  591 blitterated  6 Jul 17:14     │   └── treesitter.lua
.rw-r--r--@  540 blitterated  6 Jul 17:14     └── vim-options.lua
```

Looks good!


## Prepare dotfiles repo

### Tag latest commit

Tag last commit as "Final Gnu Stow Commit".

```sh
git tag -a gnu-stow-final -m "This is the last Gnu Stow commit before the switch to chezmoi."
```


### Push tag to origin.

```sh
git push --tags
```


### Move current dotfiles repo

chezmoi expects the dotfiles repo to reside at `~/.local/share/chezmoi`. Move `~/.dofiles` to that location.

```sh
mv ~/.dotfiles ~/.local/share
cd ~/.local/share
mv .dotfiles chezmoi
```


### Create an orphan branch

This branch will omit

WAIT!!!! I DON'T WANT AN ORPHAN BRANCH!!!!
I want to maintain the history of the files.
Shit, this is gonna be a lot more work.


### Create a branch for chezmoi

```sh
git checkout -b chezmoi
```


### Transform dotfiles file hierarchy for chezmoi

#### Dotfile repo's current Gnu Stow structure

```sh
tree -a -I .git
```

```text
.
├── .gitignore
├── __lib
│   └── source_files.sh
├── bash
│   ├── .bash_profile
│   └── .bashrc
├── bash_local.mac
│   └── .bash_local
├── bc
│   └── .bcrc
├── git
│   ├── .gitconfig
│   └── .gitignore_global
├── nvim
│   └── .config
│       └── nvim
│           ├── init.lua
│           ├── lazy-lock.json
│           └── lua
│               ├── config
│               │   └── lazy.lua
│               ├── linenumber-colors.lua
│               ├── plugins
│               │   ├── catppuccin.lua
│               │   ├── lsp-config.lua
│               │   ├── lualine.lua
│               │   ├── neotree.lua
│               │   ├── telescope.lua
│               │   └── treesitter.lua
│               └── vim-options.lua
├── psql
│   └── .psqlrc
├── README.md
├── ruby
│   ├── .gemrc
│   └── .pryrc
├── starship
│   └── .config
│       └── starship.toml
├── tmux
│   └── .tmux.conf
├── vim
│   └── .vimrc
├── Windows
│   ├── link_powershell_configs.ps1
│   └── PowerShell
│       └── Microsoft.PowerShell_profile.ps1
├── zsh
│   ├── .zprofile
│   └── .zshrc
└── zsh_local.mac
    └── .zsh_local
```


#### Repo transformation script

```sh
# .gitignore                    do nothing
# __lib/source_files.sh         do nothing

git mv bash/.bash_profile ./dot_bash_profile
git mv bash/.bashrc ./dot_bashrc
rm -rf bash

git mv bash_local.mac/.bash_local ./dot_bash_local
rm -rf bash_local.mac

git mv bc/.bcrc ./dot_bcrc
rm -rf bc

git mv git/.gitconfig ./dot_gitconfig
git mv git/.gitignore_global ./dot_gitignore_global
rm -rf git

git mv nvim/.config ./dot_config
rm -rf nvim

git mv psql/.psqlrc ./dot_psqlrc
rm -rf psql

# README.md                     do nothing

git mv ruby/.gemrc ./dot_gemrc
git mv ruby/.pryrc ./dot_pryrc
rm -rf ruby

git mv starship/.config/starship.toml ./dot_config/starship.toml
rm -rf starship

git mv tmux/.tmux.conf ./dot_tmux.conf
rm -rf tmux

git mv vim/.vimrc ./dot_vimrc
rm -rf vim

# Windows/link_powershell_configs.ps1                   save for later
# Windows/PowerShell/Microsoft.PowerShell_profile.ps1   save for later

git mv zsh/.zprofile ./dot_zprofile
git mv zsh/.zshrc ./dot_zshrc
rm -rf zsh

git mv zsh_local.mac/.zsh_local ./dot_zsh_local
rm -rf zsh_local.mac
```


#### Dotfile repo's new chezmoi structure

```sh
tree -a -I .git
```

```text
.
├── .gitignore
├── __lib
│   └── source_files.sh
├── dot_bash_local
├── dot_bash_profile
├── dot_bashrc
├── dot_bcrc
├── dot_config
│   ├── nvim
│   │   ├── init.lua
│   │   ├── lazy-lock.json
│   │   └── lua
│   │       ├── config
│   │       │   └── lazy.lua
│   │       ├── linenumber-colors.lua
│   │       ├── plugins
│   │       │   ├── catppuccin.lua
│   │       │   ├── lsp-config.lua
│   │       │   ├── lualine.lua
│   │       │   ├── neotree.lua
│   │       │   ├── telescope.lua
│   │       │   └── treesitter.lua
│   │       └── vim-options.lua
│   └── starship.toml
├── dot_gemrc
├── dot_gitconfig
├── dot_gitignore_global
├── dot_pryrc
├── dot_psqlrc
├── dot_tmux.conf
├── dot_vimrc
├── dot_zprofile
├── dot_zsh_local
├── dot_zshrc
├── README.md
└── Windows
    ├── link_powershell_configs.ps1
    └── PowerShell
        └── Microsoft.PowerShell_profile.ps1
```


## Set up chezmoi

### Copy current dotfiles in `$HOME` to a backup folder

```sh
mkdir ~/.dotbak
cd ~/.dotbak
mkdir ./.config

cp ~/.bash_local .
cp ~/.bash_profile .
cp ~/.bashrc .
cp ~/.bcrc .
cp ~/.gemrc .
cp ~/.gitconfig .
cp ~/.gitignore_global .
cp ~/.pryrc .
cp ~/.psqlrc .
cp ~/.tmux.conf .
cp ~/.vimrc .
cp ~/.zprofile .
cp ~/.zsh_local .
cp ~/.zshrc .
cp -r ~/.config/nvim ./.config
cp ~/.config/starship.toml ./.config

cd -
```

#### Restore script, JIC

```sh
cd ~/.dotbak

cp .bash_local ~
cp .bash_profile ~
cp .bashrc ~
cp .bcrc ~
cp .gemrc ~
cp .gitconfig ~
cp .gitignore_global ~
cp .pryrc ~
cp .psqlrc ~
cp .tmux.conf ~
cp .vimrc ~
cp .zprofile ~
cp .zsh_local ~
cp .zshrc ~
cp -r ~/.config/nvim ~/.config
cp .config/starship.toml ~/.config

cd -
```

### List modified dates for dotfiles in `$HOME` dir

Capture a listing of current dotfiles in `$HOME` for comparison after applying with chezmoi.

I have `ls` is aliased to `eza`.

The following `eza` options are used in the steps below:

| switch | long option | description |
| ------ | ----------- | ----------- |
| `-1`   | `--oneline`            | display one entry per line |
| `-a`   | `--all`                | show hidden and 'dot' files. Use this twice to also show the '.' and '..' directories |
| `-l`   | `--long`               | display extended file metadata as a table |
| `-R`   | `--recurse`            | recurse into directories |
| `-I GLOBS` | `--ignore-glob GLOBS`  | glob patterns (pipe-separated) of files to ignore |
| `-f`   | `--only-files`         | list only files |
| `-m`   | `--modified`           | use the modified timestamp field |
| &nbsp; | `--absolute`           | display entries with their absolute path (on, follow, off) |
| &nbsp; | `--time-style`         | how to format timestamps (default, iso, long-iso, full-iso, relative, or a custom style '+<FORMAT>' like '+%Y-%m-%d %H:%M') |
| &nbsp; | `--icons=WHEN`         | cisplay icons next to file names. WHEN = always, automatic (auto), never |


#### Create an array of dotfile names

I'm just reusing the dotfile backup dir [created above](#backup-current-dotfiles) to create this array.

```sh
watch_dots=( $(ls -1afR --absolute=on --icons=never ~/.dotbak | grep -Ev "(^$|:)" | gsed -E "s|${HOME}/.dotbak/||") )
echo $watch_dots[@]
```

```text
.bash_local
.bash_profile
.bashrc
.bcrc
.gemrc
.gitconfig
.gitignore_global
.pryrc
.psqlrc
.tmux.conf
.vimrc
.zprofile
.zsh_local
.zshrc
.config/starship.toml
.config/nvim/init.lua
.config/nvim/lazy-lock.json
.config/nvim/lua/linenumber-colors.lua
.config/nvim/lua/vim-options.lua
.config/nvim/lua/config/lazy.lua
.config/nvim/lua/plugins/catppuccin.lua
.config/nvim/lua/plugins/lsp-config.lua
.config/nvim/lua/plugins/lualine.lua
.config/nvim/lua/plugins/neotree.lua
.config/nvim/lua/plugins/telescope.lua
.config/nvim/lua/plugins/treesitter.lua
```


#### Get the listing

```sh
watch_dots=( $(ls -1afR --absolute=on --icons=never $HOME/.dotbak | grep -Ev "(^$|:)" | gsed -E "s|${HOME}/.dotbak/||") )

ls -1aflmR --absolute=on  --icons=never --time-style '+%Y-%m-%d %H:%M:%S' $watch_dots[@] | grep '^\.[r-]' | gsed -E "s/\.[rwx-]+?@\s+[0-9.k]+\s${USER}\s//"
```

```text
2025-07-06 17:14:57 /Users/blitterated/.bash_local
2025-07-06 17:14:57 /Users/blitterated/.bash_profile
2025-07-06 17:14:57 /Users/blitterated/.bashrc
2025-07-06 17:14:57 /Users/blitterated/.bcrc
2025-07-06 17:14:57 /Users/blitterated/.gemrc
2025-07-06 17:14:57 /Users/blitterated/.gitconfig
2025-07-06 17:14:57 /Users/blitterated/.gitignore_global
2025-07-06 17:14:57 /Users/blitterated/.pryrc
2025-07-06 17:14:57 /Users/blitterated/.psqlrc
2025-07-06 17:14:57 /Users/blitterated/.tmux.conf
2025-07-06 17:14:57 /Users/blitterated/.vimrc
2025-07-06 17:14:57 /Users/blitterated/.zprofile
2025-07-06 17:14:57 /Users/blitterated/.zsh_local
2025-07-06 17:14:57 /Users/blitterated/.zshrc
2025-07-06 17:14:57 /Users/blitterated/.config/nvim/lua/plugins/catppuccin.lua
2025-07-06 17:14:57 /Users/blitterated/.config/nvim/init.lua
2025-07-06 17:14:57 /Users/blitterated/.config/nvim/lazy-lock.json
2025-07-06 17:14:57 /Users/blitterated/.config/nvim/lua/config/lazy.lua
2025-07-06 17:14:57 /Users/blitterated/.config/nvim/lua/linenumber-colors.lua
2025-07-06 17:14:57 /Users/blitterated/.config/nvim/lua/plugins/lsp-config.lua
2025-07-06 17:14:57 /Users/blitterated/.config/nvim/lua/plugins/lualine.lua
2025-07-06 17:14:57 /Users/blitterated/.config/nvim/lua/plugins/neotree.lua
2025-07-06 17:14:57 /Users/blitterated/.config/starship.toml
2025-07-06 17:14:57 /Users/blitterated/.config/nvim/lua/plugins/telescope.lua
2025-07-06 17:14:57 /Users/blitterated/.config/nvim/lua/plugins/treesitter.lua
2025-07-06 17:14:57 /Users/blitterated/.config/nvim/lua/vim-options.lua
```


### Install chezmoi on MBP

```sh
brew install chezmoi
```


### Configure chezmoi on MBP

#### Ignore folders and files

The following files and directories need to be ignored for various reasons.

* `__lib/source_files.sh` - intended to be used with `stow`
* `Windows/**/*` - temporary while I work out the Mac setup first
* `Switch to chezmoi.md` - the file you're reading right now

We can use [`.chezmoiignore`](https://www.chezmoi.io/reference/special-files/chezmoiignore/) to do this.

```sh
cat << EOF > .chezmoiignore
README.md               # don't need this in $HOME
Switch to chezmoi.md    # don't need this in $HOME
Windows/                # ignore Windows folder
Windows/**              # ignore the contents of Windows
__lib/                  # ignore __lib folder
__lib/**                # ignore the contents of __lib
EOF
```


#### Config file

[Variables, a.k.a. configuration settings](https://www.chezmoi.io/reference/configuration-file/variables/)

```toml
[edit]
    command = "nvim"

[git]
    autoCommit = false
    autoPush = false
```


## Convert to Templates

### Edit and templatize `.bashrc`

#### Make `.bashrc` a template file and weave in the mac settings

Convert to template.

```sh
git mv dot_bashrc dot_bashrc.tmpl
```

Open the file to edit it.

```sh
chezmoi edit .bashrc
```

```text
chezmoi: .bashrc: not managed
```

Uh oh. Time to commit everything and try initializing chezmoi again using a URL.


#### INTERLUDE: Reinitialize chezmoi using source repo URL

Backup the current source repo.

```sh
mv $HOME/.local/share/chezmoi $HOME/.local/share/chezmoi.oops
```

Initialize chezmoi with the upstream source repo URL.

```sh
chezmoi -v init --branch chezmoi ghblit:blitterated/dotfiles.git
```

```text
Cloning into '/Users/blitterated/.local/share/chezmoi'...
remote: Enumerating objects: 245, done.
remote: Counting objects: 100% (245/245), done.
remote: Compressing objects: 100% (124/124), done.
remote: Total 245 (delta 91), reused 225 (delta 71), pack-reused 0 (from 0)
Receiving objects: 100% (245/245), 44.57 KiB | 1.11 MiB/s, done.
Resolving deltas: 100% (91/91), done.
```

`tree` showed that `$HOME/.local/share/chezmoi` and `$HOME/.local/share/chezmoi.oops` were the same except for `.DS_Store` in the latter.

See [the Appendix entry](#repo-before-after") for details.

Try to edit `.bashrc` again.

```sh
chezmoi edit .bashrc
```

```text
chezmoi: .bashrc: not managed
```

AAAAANNNNNNNDDDDDD... I'm an idiot. It works if you're in `$HOME` or specify `$HOME` in the command.

```sh
chezmoi edit ~/.bashrc
```

Unnecessary rework. Yay. Make sure you specify the path to the target file and not just its name, e.g. `~/.bashrc` and not just `.bashrc`.


#### Edit `.bashrc` template to bring in Mac settings

Open the file to edit it.

```sh
chezmoi edit ~/.bashrc
```

I think chezmoi's mapping from `.bashrc` to `dot_bashrc` breaks filetype detection.
Force it with this:

```text
:setf bash
```

Replace any code loading `.bash_local` with the following template code:

```text
{{- if eq .chezmoi.os "darwin" -}}
{{-   include bash_local/bash_darwin -}}
{{- end -}}
```


#### Move `dot_bash_local` to `bash_local/bash_darwin`

I plan to use `bash_local` as the folder for bash local machine configs.
The current `.bash_local` file is specific to a Macbook Pro.

```sh
chezmoi cd
mkdir bash_local
 git mv dot_bash_local bash_local/bash_darwin
```


#### Test the `.bashrc` template

```sh
chezmoi execute-template < dot_bashrc.tmpl
```

```text
chezmoi: template: stdin:105: bad character U+002F '/'
```

Blerg. Line 105 is this line from the template code added above:

```text
{{-   include bash_local/bash_darwin -}}
```

Turns out it just needed quotes around the file path and it works.

```text
{{-   include "bash_local/bash_darwin" -}}
```


#### Apply a verbose dry run

```sh
chezmoi apply --dry-run --verbose
```

```text
I forgot to capture the output :'(
```

Crap, the `.chezmoiignore` file isn't being respected by `chezmoi apply`.

Delete the unwanted crap.

```sh
rm README.md
rm Switch\ to\ chezmoi.md
rm -rf Windows/
rm -rf __lib
```

I removed all the comments and empty lines, and it seems to work now.
Here's the contents:

```text
README.md
Switch to chezmoi.md
Windows/
Windows/**
__lib/
__lib/**
```

_BUT_, it looks like the `bash_local` folder and its files need to be ignored.

Update `.chezmoiignore` with the following:

```text
bash_local/
bash_local/**
```

Bob's your uncle!


### Using `.chezmoiroot` and `.chezmoitemplates`

Chages made:

* Created `.chezmoiroot` file in repo root whose contents is simply "home".
* Created `home` directory in repo root and moved source directory files except for templates into it.
* Created `.chezmoitemplates` in repo root and moved templates into it.


Templating broke after doing the above.

#### Triage

##### Tried using `include` action.

```sh
cz execute-template < home/dot_bashrc.tmpl
```

```text
chezmoi: template: stdin:10:3: executing "stdin" at <include "shell_common/bash_zsh_common.sh">: error calling include: open /Users/blitterated/.local/share/chezmoi/home/shell_common/bash_zsh_common.sh: no such file or directory
```

##### Tried using the `template` action.

```sh
cz execute-template < home/dot_bashrc.tmpl
```

```text
chezmoi: template: stdin:10:12: executing "stdin" at <{{template "shell_common/bash_zsh_common.sh"}}>: template "shell_common/bash_zsh_common.sh" not defined
```

##### Tried moving the `bash_zsh_common.sh` template to the root of `.chezmoitemplates`.

```sh
mv .chezmoitemplates/shell_common/bash_zsh_common.sh .chezmoitemplates/bash_zsh_common.sh
cz execute-template < home/dot_bashrc.tmpl
```

```text
chezmoi: template: stdin:10:12: executing "stdin" at <{{template "shell_common/bash_zsh_common.sh"}}>: template "shell_common/bash_zsh_common.sh" not defined
```

##### Moved template back, tried using `includeTemplate` action.

```sh
mv .chezmoitemplates/bash_zsh_common.sh .chezmoitemplates/shell_common/bash_zsh_common.sh
cz execute-template < home/dot_bashrc.tmpl
```

```text
chezmoi: template: stdin:10:3: executing "stdin" at <includeTemplate "shell_common/bash_zsh_common.sh">: error calling includeTemplate: open /Users/blitterated/.local/share/chezmoi/home/shell_common/bash_zsh_common.sh: no such file or directory
```

##### Tried moving `.chezmoitemplates` from repo root into home source dir

```sh
mv .chezmoitemplates home/
cz execute-template < home/dot_bashrc.tmpl
```

```text
chezmoi: template: stdin:18:5: executing "stdin" at <includeTemplate "machine_local/macOS/bashrc.tmpl">: error calling includeTemplate: machine_local/macOS/bashrc.tmpl:9:3: executing "machine_local/macOS/bashrc.tmpl" at <include "machine_local/macOS/bash_zsh_common.sh">: error calling include: open /Users/blitterated/.local/share/chezmoi/home/machine_local/macOS/bash_zsh_common.sh: no such file or directory
```

##### Switched from `include` action to `includeTemplate` action in `home/.chezmoitemplates/machine_local/macOS/bashrc.tmpl`.

```sh
cz execute-template < home/dot_bashrc.tmpl
```

```text
#   ▄ ▄▖▄▖▖▖▄▖▄▖
#   ▙▘▌▌▚ ▙▌▙▘▌
# ▗ ▙▘▛▌▄▌▌▌▌▌▙▖


########################################
# Common bash + zsh config             #
########################################
...
```

*__GREAT SUCCESS!!!__*


#### Used `chezmoi apply` to find and fix the rest of the templating errors.

They were all changes from the `include` action to the `includeTemplate` action.

```sh
cz apply
```

```text
chezmoi: .zshrc: template: dot_zshrc.tmpl:10:3: executing "dot_zshrc.tmpl" at <include "shell_common/bash_zsh_common.sh">: error calling include: open /Users/blitterated/.local/share/chezmoi/home/shell_common/bash_zsh_common.sh: no such file or directory
```

```sh
cz apply
```

```text
chezmoi: .zshrc: template: dot_zshrc.tmpl:35:5: executing "dot_zshrc.tmpl" at <includeTemplate "machine_local/macOS/zshrc.tmpl">: error calling includeTemplate: machine_local/macOS/zshrc.tmpl:9:3: executing "machine_local/macOS/zshrc.tmpl" at <include "machine_local/macOS/bash_zsh_common.sh">: error calling include: open /Users/blitterated/.local/share/chezmoi/home/machine_local/macOS/bash_zsh_common.sh: no such file or directory
```

```sh
cz apply
```

```text
chezmoi.toml has changed since chezmoi last wrote it? diff/overwrite/all-overwrite/skip/quit
```

```sh
bat home/chezmoi.toml
```

```text
───────┬───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
       │ File: home/chezmoi.toml
───────┼───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
   1   │ [edit]
   2   │     command = "nvim"
   3   │
   4   │ [git]
   5   │     autoCommit = false
   6   │     autoPush = false
───────┴───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
```

```sh
cz apply
```

```text
diff --git a/chezmoi.toml b/chezmoi.toml
new file mode 100644
index 0000000000000000000000000000000000000000..6dda1421433b89aa136817e1b4fb4e34b8712656
--- /dev/null
+++ b/chezmoi.toml
@@ -0,0 +1,6 @@
+[edit]
+    command = "nvim"
+
+[git]
+    autoCommit = false
+    autoPush = false
```

`git status` didn't see any difference. :shrug:

`.chezmoitemplates` did not get written to `~`.

```sh
ls ~/.chezmoitemplates
```

```text
"/Users/blitterated/.chezmoitemplates": No such file or directory (os error 2)
```

*__GREAT SUCCESS!!!__*


## Add and templatize Karabiner's `mbp_only_complex_mods.json`

Full path: `~/.config/karabiner/assets/complex_modifications/mbp_only_complex_mods.json`


### Add `mbp_only_complex_mods.json` as a template to the source directory

#### Add `mbp_only_complex_mods.json` as a template, first try

```sh
karabiner_complex_config="~/.config/karabiner/assets/complex_modifications/mbp_only_complex_mods.json"
chezmoi add --template "${karabiner_complex_config}"
chezmoi chattr +template "${karabiner_complex_config}"
```

Trying to add the config with `chezmoi add` gave the following error:

```text
chezmoi: /Users/blitterated/.local/share/chezmoi: cannot add chezmoi file to chezmoi (/Users/blitterated/.local/share/chezmoi is protected)
```

Apparently, [you have to add each folder in `~/.config` manually](https://github.com/twpayne/chezmoi/discussions/3645).


#### Recreate the path in the source directory for the target file

Target file:

```sh
karabiner_complex_config="~/.config/karabiner/assets/complex_modifications/mbp_only_complex_mods.json"
```

Grab the dirname and replace `~/.config` above with `~/.local/share/chezmoi/home/dot_config/`.

```sh
orig_cfg_path="$( dirname "${karabiner_complex_config}" )"
dir_in_home="~/.config"
dir_in_chezmoi="~/.local/share/chezmoi/home/dot_config"
sed "s|${dir_in_home}|${dir_in_chezmoi}|g" <<< "${orig_cfg_path}"
```

```text
~/.local/share/chezmoi/home/dot_config/karabiner/assets/complex_modifications
```

Compare the original directory and the new path for chezmoi's source directory.

```text
original:                                ~/.config/karabiner/assets/complex_modifications
chezmoi:    ~/.local/share/chezmoi/home/dot_config/karabiner/assets/complex_modifications
```

Create the new path.

```sh
new_chezmoi_path=$(sed "s|${dir_in_home}|${dir_in_chezmoi}|g" <<< "${orig_cfg_path}")
mkdir -p "${new_chezmoi_path}"
```


#### Add `mbp_only_complex_mods.json` as a template, second try

Now add the Karabiner complex config as a template.

```sh
chezmoi add --template "${karabiner_complex_config}"
chezmoi chattr +template "${karabiner_complex_config}"
```

Not sure why, but a lot of the directories along the path were marked as private.

```sh
ls ~/.local/share/chezmoi/home/dot_config/private_karabiner/private_assets/private_complex_modifications/
```

```text
mbp_only_complex_mods.json.tmpl
```


#### Parameterize `mbp_only_complex_mods.json` template with data and variables

__TODO__


### Find the `vendor_id` and `product_id` for built in MacBook keyboards

Check for ids with `system_profiler`

```sh
system_profiler SPUSBDataType
```

Found a 3rd party USB keyboard, but no "Apple Internal Keyboard / Trackpad"

Karabiner reports the following IDs for a 2016 MacBook Pro M1 builtin keyboard:

```json
{
  "vendor_id": 1452
},
{
  "product_id":835
}
```

`system_profiler` reports IDs in hexidecimal, so let's convert the above IDs.

```sh
printf "0x%X\n" 1452
```

```text
0x5AC
```

```sh
printf "0x%X\n" 835
```

```text
0x343
```

Dump the output of `system_profiler` to a file.

```sh
system_profiler | tee ~/sysprfl.txt
```

__TODO:__ Figure out how to find the vendor and product IDs in the output.


## Secrets

### Free and Open Source options supported by chezmoi

| Name | FOSS | 🍎  | 🐧 | 🖼️ | Description |
| ---- | ---- | --- | --- | --- |----------- |
| [ejson](https://github.com/Shopify/ejson)                                        |  [Yes](https://github.com/Shopify/ejson)                                      |  ✅  |  ✅  |  ❌  | Terminal command using public/private key & elliptic curve cryptography. Stored in .json file safe for GH. |
| [gopass](https://www.gopass.pw/)                                                 |  [Yes](https://github.com/gopasspw/gopass)                                    |  ✅  |  ✅  |  ✅  | Terminal command that uses GPG for encryption and Git for versioning. |
| [KeePassXC](https://keepassxc.org/)                                              |  [Yes](https://github.com/keepassxreboot/keepassxc)                           |  ✅  |  ✅  |  ✅  | GUI based client. Uses master password, key file, or yubikey as master. chezmoi uses its database directly. |
| [keyring](https://www.chezmoi.io/reference/templates/keyring-functions/keyring/) |  [Yes](https://www.chezmoi.io/reference/templates/keyring-functions/keyring/) |  ✅  |  ✅  |  ✅  | Built into chezmoi. Uses the OS' native keyring, e.g. macOS Keychain, GNOME Keyring, or Windows Credential Manager. Might be difficult to transfer between machines. |
| [pass](https://www.passwordstore.org/)                                           |  [Yes](https://git.zx2c4.com/password-store/tree/)                            |  ✅  |  ✅  |  ❌  | Stores gpg encrypted files in `˜/.password-store`. |
| [passhole](https://github.com/Evidlo/passhole)                                   |  [Yes](https://github.com/Evidlo/passhole)                                    |  ✅  |  ✅  |  ✅  | CLI client for KeePassXC. |


### gopass

#### Install `gopass`

This will also install `gpg`, `openssl`, `gnutls`, and other dependencies.

```sh
brew install gopass
```

```txt
==> Fetching downloads for: gopass
✔︎ Bottle Manifest gopass (1.16.1)              Downloaded   33.8KB/ 33.8KB
✔︎ Bottle Manifest libidn2 (2.3.8)              Downloaded   12.8KB/ 12.8KB
✔︎ Bottle Manifest libtasn1 (4.21.0)            Downloaded    7.9KB/  7.9KB
✔︎ Bottle Manifest libevent (2.1.12_1)          Downloaded   17.0KB/ 17.0KB
✔︎ Bottle Manifest gnutls (3.8.11)              Downloaded   19.5KB/ 19.5KB
✔︎ Bottle Manifest libgpg-error (1.58)          Downloaded    9.3KB/  9.3KB
✔︎ Bottle Manifest libassuan (3.0.2)            Downloaded   12.9KB/ 12.9KB
✔︎ Bottle Manifest nettle (3.10.2)              Downloaded   11.9KB/ 11.9KB
✔︎ Bottle Manifest p11-kit (0.26.0)             Downloaded   10.0KB/ 10.0KB
✔︎ Bottle Manifest unbound (1.24.2)             Downloaded   14.0KB/ 14.0KB
✔︎ Bottle Manifest libgcrypt (1.11.2)           Downloaded   13.5KB/ 13.5KB
✔︎ Bottle Manifest libksba (1.6.7)              Downloaded   14.0KB/ 14.0KB
✔︎ Bottle libidn2 (2.3.8)                       Downloaded  309.8KB/309.8KB
✔︎ Bottle libtasn1 (4.21.0)                     Downloaded  165.3KB/165.3KB
✔︎ Bottle Manifest libusb (1.0.29)              Downloaded   16.2KB/ 16.2KB
✔︎ Bottle Manifest pinentry (1.3.2)             Downloaded   20.0KB/ 20.0KB
✔︎ Bottle libassuan (3.0.2)                     Downloaded  175.5KB/175.5KB
✔︎ Bottle Manifest npth (1.8)                   Downloaded    9.3KB/  9.3KB
✔︎ Bottle npth (1.8)                            Downloaded   39.5KB/ 39.5KB
✔︎ Bottle unbound (1.24.2)                      Downloaded    3.0MB/  3.0MB
✔︎ Bottle libgpg-error (1.58)                   Downloaded  575.7KB/575.7KB
✔︎ Bottle libusb (1.0.29)                       Downloaded  192.7KB/192.7KB
✔︎ Bottle Manifest gnupg (2.4.9)                Downloaded   34.4KB/ 34.4KB
✔︎ Bottle pinentry (1.3.2)                      Downloaded  132.4KB/132.4KB
✔︎ Bottle Manifest terminal-notifier (2.0.0)    Downloaded   14.1KB/ 14.1KB
✔︎ Bottle libevent (2.1.12_1)                   Downloaded  738.7KB/738.7KB
✔︎ Bottle nettle (3.10.2)                       Downloaded  987.6KB/987.6KB
✔︎ Bottle libksba (1.6.7)                       Downloaded  177.1KB/177.1KB
✔︎ Bottle terminal-notifier (2.0.0)             Downloaded  353.3KB/353.3KB
✔︎ Bottle libgcrypt (1.11.2)                    Downloaded    1.5MB/  1.5MB
✔︎ Bottle p11-kit (0.26.0)                      Downloaded  991.4KB/991.4KB
✔︎ Bottle gnutls (3.8.11)                       Downloaded    3.3MB/  3.3MB
✔︎ Bottle gnupg (2.4.9)                         Downloaded    5.4MB/  5.4MB
✔︎ Bottle gopass (1.16.1)                       Downloaded    6.5MB/  6.5MB
==> Installing dependencies for gopass: libidn2, libtasn1, nettle, p11-kit, libevent, unbound, gnutls, libgpg-error, libassuan, libgcrypt, libksba, libusb, npth, pinentry, gnupg and terminal-notifier
==> Installing gopass dependency: libidn2
==> Pouring libidn2--2.3.8.arm64_tahoe.bottle.tar.gz
🍺  /opt/homebrew/Cellar/libidn2/2.3.8: 80 files, 946.1KB
==> Installing gopass dependency: libtasn1
==> Pouring libtasn1--4.21.0.arm64_tahoe.bottle.tar.gz
🍺  /opt/homebrew/Cellar/libtasn1/4.21.0: 64 files, 723.8KB
==> Installing gopass dependency: nettle
==> Pouring nettle--3.10.2.arm64_tahoe.bottle.tar.gz
🍺  /opt/homebrew/Cellar/nettle/3.10.2: 96 files, 2.9MB
==> Installing gopass dependency: p11-kit
==> Pouring p11-kit--0.26.0.arm64_tahoe.bottle.tar.gz
🍺  /opt/homebrew/Cellar/p11-kit/0.26.0: 33 files, 4.9MB
==> Installing gopass dependency: libevent
==> Pouring libevent--2.1.12_1.arm64_tahoe.bottle.tar.gz
🍺  /opt/homebrew/Cellar/libevent/2.1.12_1: 58 files, 2.4MB
==> Installing gopass dependency: unbound
==> Pouring unbound--1.24.2.arm64_tahoe.bottle.tar.gz
🍺  /opt/homebrew/Cellar/unbound/1.24.2: 59 files, 6.5MB
==> Installing gopass dependency: gnutls
==> Pouring gnutls--3.8.11.arm64_tahoe.bottle.tar.gz
🍺  /opt/homebrew/Cellar/gnutls/3.8.11: 1,303 files, 12MB
==> Installing gopass dependency: libgpg-error
==> Pouring libgpg-error--1.58.arm64_tahoe.bottle.tar.gz
🍺  /opt/homebrew/Cellar/libgpg-error/1.58: 50 files, 1.9MB
==> Installing gopass dependency: libassuan
==> Pouring libassuan--3.0.2.arm64_tahoe.bottle.tar.gz
🍺  /opt/homebrew/Cellar/libassuan/3.0.2: 18 files, 579.3KB
==> Installing gopass dependency: libgcrypt
==> Pouring libgcrypt--1.11.2.arm64_tahoe.bottle.tar.gz
🍺  /opt/homebrew/Cellar/libgcrypt/1.11.2: 24 files, 4.0MB
==> Installing gopass dependency: libksba
==> Pouring libksba--1.6.7.arm64_tahoe.bottle.tar.gz
🍺  /opt/homebrew/Cellar/libksba/1.6.7: 19 files, 540.8KB
==> Installing gopass dependency: libusb
==> Pouring libusb--1.0.29.arm64_tahoe.bottle.tar.gz
🍺  /opt/homebrew/Cellar/libusb/1.0.29: 23 files, 642.5KB
==> Installing gopass dependency: npth
==> Pouring npth--1.8.arm64_tahoe.bottle.tar.gz
🍺  /opt/homebrew/Cellar/npth/1.8: 13 files, 172.4KB
==> Installing gopass dependency: pinentry
==> Pouring pinentry--1.3.2.arm64_tahoe.bottle.tar.gz
🍺  /opt/homebrew/Cellar/pinentry/1.3.2: 13 files, 472.9KB
==> Installing gopass dependency: gnupg
==> Pouring gnupg--2.4.9.arm64_tahoe.bottle.tar.gz
🍺  /opt/homebrew/Cellar/gnupg/2.4.9: 144 files, 15.6MB
==> Installing gopass dependency: terminal-notifier
==> Pouring terminal-notifier--2.0.0.arm64_tahoe.bottle.tar.gz
🍺  /opt/homebrew/Cellar/terminal-notifier/2.0.0: 13 files, 488.6KB
==> Installing gopass
==> Pouring gopass--1.16.1.arm64_tahoe.bottle.tar.gz
🍺  /opt/homebrew/Cellar/gopass/1.16.1: 12 files, 17.2MB
==> Running `brew cleanup gopass`...
Disable this behaviour by setting `HOMEBREW_NO_INSTALL_CLEANUP=1`.
Hide these hints with `HOMEBREW_NO_ENV_HINTS=1` (see `man brew`).
==> Caveats
zsh completions have been installed to:
  /opt/homebrew/share/zsh/site-functions
```


#### Setup `gpg`

Remember, `gpg` was installed alongside `gopass` above.

##### Create a new key pair with `gpg`

```sh
gpg --full-generate-key
```

```text
gpg (GnuPG) 2.4.9; Copyright (C) 2025 g10 Code GmbH
This is free software: you are free to change and redistribute it.
There is NO WARRANTY, to the extent permitted by law.

Please select what kind of key you want:
   (1) RSA and RSA
   (2) DSA and Elgamal
   (3) DSA (sign only)
   (4) RSA (sign only)
   (9) ECC (sign and encrypt) *default*
  (10) ECC (sign only)
  (14) Existing key from card
Your selection? 1
RSA keys may be between 1024 and 4096 bits long.
What keysize do you want? (3072) 3072
Requested keysize is 3072 bits
Please specify how long the key should be valid.
         0 = key does not expire
      <n>  = key expires in n days
      <n>w = key expires in n weeks
      <n>m = key expires in n months
      <n>y = key expires in n years
Key is valid for? (0) 5y
Key expires at Fri Jan 17 14:41:03 2031 CST
Is this correct? (y/N) y

GnuPG needs to construct a user ID to identify your key.

Real name: Pete Young
Email address: blitterated@proton.me
Comment: Blitterated
You selected this USER-ID:
    "Pete Young (Blitterated) <blitterated@proton.me>"

Change (N)ame, (C)omment, (E)mail or (O)kay/(Q)uit? o
We need to generate a lot of random bytes. It is a good idea to perform
some other action (type on the keyboard, move the mouse, utilize the
disks) during the prime generation; this gives the random number
generator a better chance to gain enough entropy.
We need to generate a lot of random bytes. It is a good idea to perform
some other action (type on the keyboard, move the mouse, utilize the
disks) during the prime generation; this gives the random number
generator a better chance to gain enough entropy.
gpg: directory '/Users/pete/.gnupg/openpgp-revocs.d' created
gpg: revocation certificate stored as '/Users/pete/.gnupg/openpgp-revocs.d/BABEFEEDDADABEEFCACADADADEADFACEFADEDEAF.rev'
public and secret key created and signed.

pub   rsa3072 2026-01-18 [SC] [expires: 2031-01-17]
      BABEFEEDDADABEEFCACADADADEADFACEFADEDEAF
uid                      Pete Young (Blitterated) <blitterated@proton.me>
sub   rsa3072 2026-01-18 [E] [expires: 2031-01-17]
```

List secret keys to see your new key

```sh
gpg --list-secret-keys
# - or -
gpg -K
```

```text
gpg: checking the trustdb
gpg: marginals needed: 3  completes needed: 1  trust model: pgp
gpg: depth: 0  valid:   1  signed:   0  trust: 0-, 0q, 0n, 0m, 0f, 1u
gpg: next trustdb check due at 2031-01-17
[keyboxd]
---------
sec   rsa3072 2026-01-18 [SC] [expires: 2031-01-17]
      BABEFEEDDADABEEFCACADADADEADFACEFADEDEAF
uid           [ultimate] Pete Young (Blitterated) <blitterated@proton.me>
ssb   rsa3072 2026-01-18 [E] [expires: 2031-01-17]
```


##### Editing the key

You can enter `gpg`'s interactive prompt to edit the key. You just need to obtain the key's ID first.

```sh
gpg --list-keys
```

```text
[keyboxd]
---------
pub   rsa3072 2026-01-18 [SC] [expires: 2031-01-17]
      BABEFEEDDADABEEFCACADADADEADFACEFADEDEAF
uid           [ultimate] Pete Young (Blitterated) <blitterated@proton.me>
sub   rsa3072 2026-01-18 [E] [expires: 2031-01-17]
```

```sh
gpg --edit-key BABEFEEDDADABEEFCACADADADEADFACEFADEDEAF
```

```text
gpg (GnuPG) 2.4.9; Copyright (C) 2025 g10 Code GmbH
This is free software: you are free to change and redistribute it.
There is NO WARRANTY, to the extent permitted by law.

Secret key is available.

sec  rsa3072/B332B331135DAD5
     created: 2026-01-18  expires: 2031-01-17  usage: SC
     trust: ultimate      validity: ultimate
ssb  rsa3072/1F4273D47B16BEEF
     created: 2026-01-18  expires: 2031-01-17  usage: E
[ultimate] (1). Pete Young (Blitterated) <blitterated@proton.me>
```

```sh
gpg> passwd
```


__EXAMPLES:__

* [Change expiration with `gpg --edit-key`](https://www.youtube.com/watch?v=FhwsfH2TpFA&t=137)
* [Change master password with `gpg --edit-key`](https://www.cyberciti.biz/faq/linux-unix-gpg-change-passphrase-command/)


#### Setup `gopass`

By default, `gopass` uses `git` and `gpg`.

Filesystem Locations:

| Name           | Filesystem Location                     |
| -------------- | --------------------------------------- |
| Password Store | `$HOME/.local/share/gopass/stores/root` |
| Configuration  | `$HOME/.config/gopass/config`           |


##### Initialize a new store

```sh
gopass --yes setup --alias chezmoi --create --name "blitterated" --email "blitterated@proton.me"
```

```text
   __     _    _ _      _ _   ___   ___
 /'_ '\ /'_'\ ( '_'\  /'_' )/',__)/',__)
( (_) |( (_) )| (_) )( (_| |\__, \\__, \
'\__  |'\___/'| ,__/''\__,_)(____/(____/
( )_) |       | |
 \___/'       (_)

🌟 Welcome to gopass!
🌟 Initializing a new password store ...
🔐 Using crypto backend: gpgcli
💾 Using storage backend: gitfs
🌟 Configuring your password store ...
✅ Configuration written
```


##### Create a new secret

The docs suggest using `gopass new`, but that forces you through a menu.

```sh
gopass new
```

```text
🌟 Welcome to the secret creation wizard (gopass create)!
🧪 Hint: Use 'gopass edit -c' for more control!
[ 0] Website login
[ 1] PIN Code (numerical)

Please select the type of secret you would like to create (q to abort) [0]: 2
Please select the type of secret you would like to create (q to abort) [0]: 0
0
🧪 Creating Website login
  [1] Website URL                            []: HOMEBREW_GITHUB_API_TOKEN
  [2] Username                               []: blitterated
  [3] Generate Password?                     [Y/n/q]: n
Enter Password for the Website:
Retype Password for the Website:
✅ Credentials saved to "websites/HOMEBREW_GITHUB_API_TOKEN/blitterated"
```

I want to add a an API key, and using `gopass new` left me with a key hierarchy like so:

```text
gopass
└── websites/
    └── HOMEBREW_GITHUB_API_TOKEN/
        └── blitterated
```

Gross.

Then I discovered `gopass insert`, and I tried it out with another API key I wanted to add.

```sh
gopass insert apis/GEMINI_API_KEY
```

```text
Enter password for apis/GEMINI_API_KEY: AIis5uchJu1CyJa22MySn3ez38locKPumpzUpIQ
Retype password for apis/GEMINI_API_KEY: AIis5uchJu1CyJa22MySn3ez38locKPumpzUpIQ
```

```sh
gopass show apis/GEMINI_API_KEY
```

```text
Secret: apis/GEMINI_API_KEY

AIis5uchJu1CyJa22MySn3ez38locKPumpzUpIQ
```

My resulting store:

```sh
gopass ls
```

```text
gopass
└── apis/
    ├── GEMINI_API_KEY
    └── HOMEBREW_GITHUB_API_TOKEN/
        └── blitterated
```

Here's the fix for `HOMEBREW_GITHUB_API_TOKEN`:

```sh
gopass rm -r apis/HOMEBREW_GITHUB_API_TOKEN
```

```text
Are you sure you would like to recursively delete "apis/HOMEBREW_GITHUB_API_TOKEN"? [y/N/q]: y
```

```sh
gopass ls
```

```text
gopass
└── apis/
    └── GEMINI_API_KEY
```

```sh
gopass insert apis/HOMEBREW_GITHUB_API_TOKEN
```

```text
Enter password for apis/HOMEBREW_GITHUB_API_TOKEN: ghp_tHeaCtuALpa55w0rdIMl00kiNgFoR
Retype password for apis/HOMEBREW_GITHUB_API_TOKEN: ghp_tHeaCtuALpa55w0rdIMl00kiNgFoR

```sh
gopass ls
```

```text
gopass
└── apis/
    ├── GEMINI_API_KEY
    └── HOMEBREW_GITHUB_API_TOKEN
```

```sh
gopass show HOMEBREW_GITHUB_API_TOKEN
```

```text
⚠ Entry "HOMEBREW_GITHUB_API_TOKEN" not found. Starting search...
✅ Found exact match in "apis/HOMEBREW_GITHUB_API_TOKEN"
Secret: apis/HOMEBREW_GITHUB_API_TOKEN

ghp_tHeaCtuALpa55w0rdIMl00kiNgFoR
```

Honestly, there's probably a way to move the key around in gopass. It might even be doable by editing the store's filesystem directly.


#### TODO

* [`gopass mounts`](https://www.youtube.com/watch?v=EB9cW9RjiSs&t=601s)
* [`gopass insert`](https://www.youtube.com/watch?v=EB9cW9RjiSs&t=717s)



#### References

* gopass
    * [gopass README](https://github.com/gopasspw/gopass/blob/master/README.md)
    * [gopass SETUP](https://github.com/gopasspw/gopass/blob/master/docs/setup.md)
    * [Issue #4188: Repetitive password typing using gopass with age backend](https://github.com/twpayne/chezmoi/discussions/4188)
* [bluefin-chezmoi-gopass-labs workshop](https://github.com/jamesfreeman959/bluefin-chezmoi-gopass-labs/tree/main)
    * [Lab 4: Managing Secrets with Gopass](https://github.com/jamesfreeman959/bluefin-chezmoi-gopass-labs/blob/main/lab-4-gopass.md)
    * [Lab 5: Managing Dotfiles with Chezmoi](https://github.com/jamesfreeman959/bluefin-chezmoi-gopass-labs/blob/main/lab-5-chezmoi.md)
* [Andrew Tropin: Dev Team Secrets with gpg, git and gopass](https://www.youtube.com/watch?v=EB9cW9RjiSs)


#### Issues with `gopass` and `gopassRaw` functions

 chezmoi cmd | shell cmd |
| ----------- | --------- |
| `gopass`    | `/opt/homebrew/bin/gopass show --password apis/HOMEBREW_GITHUB_API_TOKEN` |
| `gopassRaw` | `/opt/homebrew/bin/gopass show --noparsing apis/HOMEBREW_GITHUB_API_TOKEN` |

__NOTE:__ One way to see the shell command associated with the chezmoi gopass function is to misspell the password name.

##### Template result using `gopass`

Template line:

```sh
export HOMEBREW_GITHUB_API_TOKEN="{{ gopass "apis/HOMEBREW_GITHUB_API_TOKEN" }}"
```

Transformation by `chezmoi apply`:

```text
export HOMEBREW_GITHUB_API_TOKEN="apis/HOMEBREW_GITHUB_API_TOKEN/"
```

##### Template result using `gopassRaw`

Template line:

```sh
export HOMEBREW_GITHUB_API_TOKEN="{{ gopassRaw "apis/HOMEBREW_GITHUB_API_TOKEN" }}"
```

Transformation by `chezmoi apply`:

```text
export HOMEBREW_GITHUB_API_TOKEN="apis/HOMEBREW_GITHUB_API_TOKEN/
└── blitterated

"
```

##### Triage

Check the output from `gopass`'s shell command.

```sh
/opt/homebrew/bin/gopass show --password apis/HOMEBREW_GITHUB_API_TOKEN
```

```text
apis/HOMEBREW_GITHUB_API_TOKEN/
└── blitterated
```

Check the output from `gopassRaw`'s shell command.

```sh
/opt/homebrew/bin/gopass show --noparsing apis/HOMEBREW_GITHUB_API_TOKEN
```

```text
apis/HOMEBREW_GITHUB_API_TOKEN/
└── blitterated
```

Ah, so the problem is that the password is in a file called `blitterated` in a directory called `apis/HOMEBREW_GITHUB_API_TOKEN`.

```sh
gopass ls
```

```text
gopass
└── apis/
    └── HOMEBREW_GITHUB_API_TOKEN/
        └── blitterated
```

I was thinking it was in a file called `HOMEBREW_GITHUB_API_TOKEN` in a folder called `apis`.

Let's try both commands again, but with `/blitterated` added to the path:

Check the output from `gopass`'s shell command.

```sh
/opt/homebrew/bin/gopass show --password apis/HOMEBREW_GITHUB_API_TOKEN/blitterated
```

```text
ghp_tHeaCtuALpa55w0rdIMl00kiNgFoR
```

Check the output from `gopassRaw`'s shell command.

```sh
/opt/homebrew/bin/gopass show --noparsing apis/HOMEBREW_GITHUB_API_TOKEN/blitterated
```

```text
Secret: apis/HOMEBREW_GITHUB_API_TOKEN/blitterated

ghp_tHeaCtuALpa55w0rdIMl00kiNgFoR
url: HOMEBREW_GITHUB_API_TOKEN
username: blitterated
```

So, it looks like we need to use the `gopass` function with `/blitterated` in the key path.

__SECOND TRY__

Template line:

```sh
export HOMEBREW_GITHUB_API_TOKEN="{{ gopass "apis/HOMEBREW_GITHUB_API_TOKEN/blitterated" }}"
```

Transformation by `chezmoi apply`:

```text
export HOMEBREW_GITHUB_API_TOKEN="ghp_tHeaCtuALpa55w0rdIMl00kiNgFoR"
```

Hellyeahluyah!


## Tool Configuration

* fzf
* ripgrep
* yazi
* zoxide
* bat


## Machine to Machine Differences

The [chezmoi Docs](https://www.chezmoi.io/user-guide/manage-machine-to-machine-differences/) have the following recommendations.

If you're trying to manage configuration differences between machines in a file, use templates.

If you're wanting to exclude entire files or directories for a given machine, use template code inside of `.chezmoiignore`.

The latter requires using some ugly conditionals. Since we want to ignore files unless they apply to a specific machine, we need to add an entry to `.chezmoiignore` when running chezmoi on a different machine.
For example:

```if ne "" chezmoi.hostname
{{- if ne .chezmoi.os "windows" }}
Documents\WindowsPowerShell         # Ignore Windows PowerShell 5 configuration
Documents\PowerShell                # Ignore Windows PowerShell 7.5 configuration
{{- end }}
```


### Exploring chezmoi's Data

The chezmoi [Testing templates](https://www.chezmoi.io/user-guide/templating/#testing-templates) docs in the [User Guide]() show a neat way similar to immediate mode for seeing what values are set for keys.

```sh
chezmoi execute-template 'hostname: {{ .chezmoi.hostname }}
OS: {{ .chezmoi.os }}
arch: {{ .chezmoi.arch }}'
```

```text
hostname: blitterated
OS: darwin
arch: arm64
```

We can also dump all of chezmoi's data in JSON format with the following:

```sh
chezmoi data
```

Here's another way of getting hostname, OS, and architecture using `jq`.

```sh
chezmoi data | jq ".chezmoi.hostname,.chezmoi.os,.chezmoi.arch"
```

```text
"blitterated"
"darwin"
"arm64"
```

chezmoi's [Variables docs](https://www.chezmoi.io/reference/templates/variables/) cover available variables and settings,





















## TODO

* ✅ Extract common config from `dot_bashrc.tmpl` and `dot_zshrc.tmpl` and templatize.
* ✅ Test cman function.
* ✅ Add GCP tools to `dot_bashrc.tmpl` and `dot_zshrc.tmpl`.
* ✅ Have setup for specific utils check for utils' existence first. Print an error if not found.
* ✅ Change `shell_local` to `machine_local`.
* ✅ Move macOS/darwin related config under `machine_local/macOS`.


### Post Migration Follow Ups

#### Configuration file changes

* ✅ Swap out `nvim` for `vim` as editor in `~/.pryrc`.
* ✅ Starship for `bash`.
* ✅ Move `STM32_PRG_PATH` out of `dot_bashrc` and `dot_zshrc`.
* ✅ Load hombrew completions for `zsh` in `~/.zsh_local`.
* Templatize `chezmoi.toml` into `.chezmoi.toml.tmpl`.
    * 20251016: Ugh, can't remember why I wanted to do this now. 
    * 20251021: I think it may have been these:
        * [twpaynes's .chezmoi.toml.tmpl](https://github.com/twpayne/dotfiles/blob/master/home/.chezmoi.toml.tmpl)
        * [twpaynes's example .chezmoi.toml.tmpl](https://github.com/twpayne/dotfiles-example/blob/master/.chezmoi.toml.tmpl)
        * [kahowell's .chezmoi.toml.tmpl](https://github.com/kahowell/dotfiles/blob/main/.chezmoi.toml.tmpl)
* Use `Windows/link_powershell_configs.ps1` code during run_once script time to link PowerShell 5 and 7.5 configs to same file.
* `work_google_cloud.sh` is zsh specific. Create one for bash.
* `~/.zprofile` is empty. Do I need it for anything?
* Add rc files for POSIX sh, ash, and dash? Fat chance of that happening, it's goofy af.


#### Add to chezmoi source directory

* `~/.config/homebrew`
* `~/.config/karabiner/assets/complex_modifications/mbp_only_complex_mods.json`
    * `vendor_id` and `product_id` will need to be templated and set to mac model specific values.
        * Example for 2021 16" MacBook Pro M1 Max:

            "vendor_id": 1452
            "product_id":835

* `~/.hammerspoon`
* `~/.config/ghostty`
* `~/.config/btop/btop.conf`
* `~/Library/Application Support/REAPER/*`


#### Dependency Management

These dependencies are expected to be installed on the system.

* chezmoi
* homebrew
* git
* figlet
    * miniwi font for figlet
* eza
* bc




















## chezmoi Gotchas


### No landing page for the User Guide docs

The [Reference docs](https://www.chezmoi.io/reference/) land you on page that sets up all the sections of the Reference.

However, the [User Guide](https://www.chezmoi.io/user-guide/command-overview/) drops you straight into its first section, [Command overview](https://www.chezmoi.io/user-guide/command-overview/).


--------------------------------------------------------------------------------

### Converting a dotfile to a template after it's already been added to the source directory breaks its history in Git.

__NOTE:__ This only applies if you've previously added the config file to the source directory, and it has multiple committed changes.

Using `chezmoi chattr +template ~/.foobar` breaks the history of the original file by deleting it and adding the templated version as a new file to Git.
Here's what the `git status` looks like:

```text
git status
```

```text
On branch chezmoi
Your branch is up to date with 'origin/chezmoi'.

Changes not staged for commit:
  ...
        deleted:    dot_bashrc

Untracked files:
  ...
        dot_bashrc.tmpl
```

To preserve the file's history, use `git mv` instead.

```sh
git mv dot_bashrc dot_bashrc.tmpl
git status
```

```text
On branch chezmoi
Your branch is up to date with 'origin/chezmoi'.

Changes to be committed:
  ...
        renamed:    dot_bashrc -> dot_bashrc.tmpl
```


--------------------------------------------------------------------------------

### Make file paths relative to the source repo when passing them as arguments to chezmoi commands.

Simply specifying the file name to edit only works if you're currently in `$HOME`. Otherwise, make sure you specify `$HOME` or `~` in the file path parameter.

This only works in `$HOME`:

```sh
chezmoi edit .bashrc
```

Otherwise you'll get this error:

```text
chezmoi: .bashrc: not managed
```

This will work from any directory:

```sh
chezmoi edit ~/.bashrc
```

[See what happened here](#reinit-chezmoi). __TODO:__ Recreate this link. It was deleted while cleaning up intra-doc links for GitHubs crappy extended Markdown link support.


--------------------------------------------------------------------------------

### Be sure to check the properties of files and directories you add manually.

chezmoi will examine your pre-existing config file's permissions when you use `chezmoi add` to add it to the source directory.
The config file's name will be prefaced with some combination of chezmoi's file name prefixes: `private_`, `executable_`, and `readonly_`.

If you add your config file's manually, and you want to maintain the same file permissions, you'll need to add the appropriate chezmoi file permission prefixes to the file's name.

This is the same as using the `dot_` prefix for any config file whose name starts with a dot, e.g. `.bashrc` gets renamed to `dot_bashrc` in the source directory.


--------------------------------------------------------------------------------

### chezmoi file extensions can break Vim's file type detection.

The way chezmoi renames files in the source repo can break Vim's file type detection.
For example, Vim will detect `.bashrc` as a Bash file, but it fails with `dot_bashrc`.

It happens with the edit command `chezmoi edit ~/.bashrc` if you've made the source file a template with the `.tmpl` extension.
Here's what I got from `:ls` in Vim while editing `.bashrc`:

```txt
/private/var/folders/s9/84x1rz2j02g5pth66xsm7vv80000gp/T/chezmoi-edit663884950/.bashrc.tmpl
```

The quick fix is to run the following in Vim:

```text
:setf bash
```


--------------------------------------------------------------------------------

### Don't use comments in `.chezmoiignore`.

...or chezmoi.toml


--------------------------------------------------------------------------------

### Paths to includes and templates must be relative to the top level template when nesting templates, I think.

The grisly details are in the Appendix section below. __TODO:__ Link to "Getting Templates to Work" section in Appendix below.


--------------------------------------------------------------------------------

### Favor the `includeTemplate` function over the `template` function.

From [chezmoi's intro to templating](https://www.chezmoi.io/user-guide/templating/#introduction) doc:

> chezmoi uses the [text/template ](https://pkg.go.dev/text/template)syntax from Go extended with [text template functions from sprig](http://masterminds.github.io/sprig/).

`template` is an existing action in Golang's `text/template` standard lib. `includeTemplate` is a function provided by chezmoi. `includeTemplate` has better context of the source state than `template` does.
This becomes very clear the first time you need to include a template in another themplate.


--------------------------------------------------------------------------------

### What template file does this bit of code live in?

It's tricky to figure out what template file your config code lives in when looking at `.bashrc` or `.zshrc`.
To make it a little easier, I generated section headers and footers using [`figlet`](http://www.figlet.org/) with the [`miniwi`](https://github.com/xero/figlet-fonts/blob/master/miniwi.flf) font.

Figlet is easy to install with homebrew.

```sh
brew install figlet
```

Next, download the [`miniwi`](https://raw.githubusercontent.com/xero/figlet-fonts/refs/heads/master/miniwi.flf) font and drop it in the figlet font directory found here:

```sh
ls $(brew --prefix figlet)/share/figlet/fonts
```

I created a shell function to generate the headers and footers and stuck it in my `.bashrc` and `.zshrc`.

```sh
# Convenience function for generating rc file
# section headers and footers using figlet.
fighead () {
  local header_text="$(echo "$1" | tr '[:lower:]' '[:upper:]')"

  echo -e "BEGIN ${header_text}\nEND ${header_text}" | \
  figlet -w 200 -f miniwi | \

  # Turn each line of header/footer into a shell comment line
  while read -r ln; do echo "# ${ln}"; done
}
```


--------------------------------------------------------------------------------

### Getting stuck in a sub-shell with `chezmoi cd`

`chezmoi cd` creates a sub-shell for reasons specified in the docs [here]().

> `chezmoi cd` spawns a shell because it is not possible for a program to change the working directory of its parent process.

Use this alias in your shell instead:

```sh
alias czcd=cd "$(chezmoi source-path)"
```


























## Appendix

### Set up local repo for the wiki

```sh
chezmoi cd
cd ..
git clone git@ghblit:blitterated/dotfiles.wiki.git chezmoi_wiki
cd chezmoi_wiki
git config user.name "blitterated"
git config user.email "blitterated@protonmail.com"
```


--------------------------------------------------------------------------------

### Source repo file system tree before and after results

Before reinit:

```sh
tree -a -I .git
```

```text
drwxr-xr-x@    - blitterated 12 Jul 23:29 .
.rw-r--r--@  539 blitterated 12 Jul 14:01 ├── .chezmoiignore
.rw-r--r--@  10k blitterated  8 Jul 10:42 ├── .DS_Store
.rw-r--r--@   19 blitterated 18 May 22:07 ├── .gitignore
drwxr-xr-x@    - blitterated  2 Jul 14:02 ├── __lib
.rw-r--r--@ 1.1k blitterated  2 Jul 14:02 │   └── source_files.sh
.rw-r--r--@  154 blitterated 12 Jul 01:08 ├── chezmoi.toml
.rw-r--r--@ 1.6k blitterated  9 Jun 18:22 ├── dot_bash_local
.rw-r--r--@   76 blitterated 18 May 22:07 ├── dot_bash_profile
.rw-r--r--@ 2.6k blitterated 12 Jul 23:28 ├── dot_bashrc.tmpl
.rw-r--r--@  114 blitterated 18 May 03:05 ├── dot_bcrc
drwxr-xr-x@    - blitterated  7 Jul 22:32 ├── dot_config
drwxr-xr-x@    - blitterated  6 Jun 00:01 │   ├── nvim
.rw-r--r--@  665 blitterated  6 Jun 00:01 │   │   ├── init.lua
.rw-r--r--@ 1.2k blitterated  7 Jun 15:27 │   │   ├── lazy-lock.json
drwxr-xr-x@    - blitterated  5 Jun 23:59 │   │   └── lua
drwxr-xr-x@    - blitterated  5 Jun 23:59 │   │       ├── config
.rw-r--r--@ 1.3k blitterated  3 Jun 16:52 │   │       │   └── lazy.lua
.rw-r--r--@  162 blitterated  5 Jun 23:48 │   │       ├── linenumber-colors.lua
drwxr-xr-x@    - blitterated  2 Jul 01:19 │   │       ├── plugins
.rw-r--r--@  155 blitterated 20 Apr 18:15 │   │       │   ├── catppuccin.lua
.rw-r--r--@  605 blitterated  7 Jun 15:27 │   │       │   ├── lsp-config.lua
.rw-r--r--@  162 blitterated  5 Jun 23:03 │   │       │   ├── lualine.lua
.rw-r--r--@  413 blitterated  4 Jun 13:42 │   │       │   ├── neotree.lua
.rw-r--r--@  303 blitterated 20 Apr 22:02 │   │       │   ├── telescope.lua
.rw-r--r--@  591 blitterated 20 Apr 21:53 │   │       │   └── treesitter.lua
.rw-r--r--@  540 blitterated  3 Jun 17:40 │   │       └── vim-options.lua
.rw-r--r--@ 3.8k blitterated 20 May 23:40 │   └── starship.toml
.rw-r--r--@   51 blitterated 13 Feb  2024 ├── dot_gemrc
.rw-r--r--@  115 blitterated 25 Mar  2024 ├── dot_gitconfig
.rw-r--r--@   24 blitterated 18 May 03:05 ├── dot_gitignore_global
.rw-r--r--@   66 blitterated 18 May 22:49 ├── dot_pryrc
.rw-r--r--@  987 blitterated 18 May 03:05 ├── dot_psqlrc
.rw-r--r--@ 1.8k blitterated 18 May 03:05 ├── dot_tmux.conf
.rw-r--r--@ 2.5k blitterated 18 May 03:05 ├── dot_vimrc
.rw-r--r--@    0 blitterated 30 May 15:33 ├── dot_zprofile
.rw-r--r--@ 2.1k blitterated  9 Jun 18:27 ├── dot_zsh_local
.rw-r--r--@ 2.2k blitterated  2 Jul 01:34 ├── dot_zshrc
.rw-r--r--@  102 blitterated 18 May 22:07 ├── README.md
.rw-r--r--@  42k blitterated 12 Jul 23:31 ├── 'Switch to chezmoi.md'
drwxr-xr-x@    - blitterated 30 May 15:34 └── Windows
.rw-r--r--@ 1.4k blitterated 30 May 15:34     ├── link_powershell_configs.ps1
drwxr-xr-x@    - blitterated 30 May 15:34     └── PowerShell
.rw-r--r--@ 5.8k blitterated 30 May 15:34         └── Microsoft.PowerShell_profile.ps1
```

After reinit:

```sh
tree -a -I .git
```

```text
drwxr-xr-x@    - blitterated 13 Jul 00:00 .
.rw-r--r--@  539 blitterated 13 Jul 00:00 ├── .chezmoiignore
.rw-r--r--@   19 blitterated 13 Jul 00:00 ├── .gitignore
drwxr-xr-x@    - blitterated 13 Jul 00:00 ├── __lib
.rw-r--r--@ 1.1k blitterated 13 Jul 00:00 │   └── source_files.sh
.rw-r--r--@  154 blitterated 13 Jul 00:00 ├── chezmoi.toml
.rw-r--r--@ 1.6k blitterated 13 Jul 00:00 ├── dot_bash_local
.rw-r--r--@   76 blitterated 13 Jul 00:00 ├── dot_bash_profile
.rw-r--r--@ 2.6k blitterated 13 Jul 00:00 ├── dot_bashrc.tmpl
.rw-r--r--@  114 blitterated 13 Jul 00:00 ├── dot_bcrc
drwxr-xr-x@    - blitterated 13 Jul 00:00 ├── dot_config
drwxr-xr-x@    - blitterated 13 Jul 00:00 │   ├── nvim
.rw-r--r--@  665 blitterated 13 Jul 00:00 │   │   ├── init.lua
.rw-r--r--@ 1.2k blitterated 13 Jul 00:00 │   │   ├── lazy-lock.json
drwxr-xr-x@    - blitterated 13 Jul 00:00 │   │   └── lua
drwxr-xr-x@    - blitterated 13 Jul 00:00 │   │       ├── config
.rw-r--r--@ 1.3k blitterated 13 Jul 00:00 │   │       │   └── lazy.lua
.rw-r--r--@  162 blitterated 13 Jul 00:00 │   │       ├── linenumber-colors.lua
drwxr-xr-x@    - blitterated 13 Jul 00:00 │   │       ├── plugins
.rw-r--r--@  155 blitterated 13 Jul 00:00 │   │       │   ├── catppuccin.lua
.rw-r--r--@  605 blitterated 13 Jul 00:00 │   │       │   ├── lsp-config.lua
.rw-r--r--@  162 blitterated 13 Jul 00:00 │   │       │   ├── lualine.lua
.rw-r--r--@  413 blitterated 13 Jul 00:00 │   │       │   ├── neotree.lua
.rw-r--r--@  303 blitterated 13 Jul 00:00 │   │       │   ├── telescope.lua
.rw-r--r--@  591 blitterated 13 Jul 00:00 │   │       │   └── treesitter.lua
.rw-r--r--@  540 blitterated 13 Jul 00:00 │   │       └── vim-options.lua
.rw-r--r--@ 3.8k blitterated 13 Jul 00:00 │   └── starship.toml
.rw-r--r--@   51 blitterated 13 Jul 00:00 ├── dot_gemrc
.rw-r--r--@  115 blitterated 13 Jul 00:00 ├── dot_gitconfig
.rw-r--r--@   24 blitterated 13 Jul 00:00 ├── dot_gitignore_global
.rw-r--r--@   66 blitterated 13 Jul 00:00 ├── dot_pryrc
.rw-r--r--@  987 blitterated 13 Jul 00:00 ├── dot_psqlrc
.rw-r--r--@ 1.8k blitterated 13 Jul 00:00 ├── dot_tmux.conf
.rw-r--r--@ 2.5k blitterated 13 Jul 00:00 ├── dot_vimrc
.rw-r--r--@    0 blitterated 13 Jul 00:00 ├── dot_zprofile
.rw-r--r--@ 2.1k blitterated 13 Jul 00:00 ├── dot_zsh_local
.rw-r--r--@ 2.2k blitterated 13 Jul 00:00 ├── dot_zshrc
.rw-r--r--@  102 blitterated 13 Jul 00:00 ├── README.md
.rw-r--r--@  42k blitterated 13 Jul 00:00 ├── 'Switch to chezmoi.md'
drwxr-xr-x@    - blitterated 13 Jul 00:00 └── Windows
.rw-r--r--@ 1.4k blitterated 13 Jul 00:00     ├── link_powershell_configs.ps1
drwxr-xr-x@    - blitterated 13 Jul 00:00     └── PowerShell
.rw-r--r--@ 5.8k blitterated 13 Jul 00:00         └── Microsoft.PowerShell_profile.ps1
```

They're the same except for `.DS_Store`.


--------------------------------------------------------------------------------

### Getting Templates to Work

I'd extracted common shell config code to various template files.
Code common to both `.bashrc` and `.zshrc` on all machines was extracted to `shell_common/bash_zsh_common.sh`.
Mac specific shell config in `.bashrc` was extracted to `shell_local/bash_darwin.sh.tmpl`.
Mac specific shell config in `.zshrc` was extracted to `shell_local/zsh_darwin.sh.tmpl`.


```sh
mkdir shell_common
mv bash_zsh_common.sh shell_common
nvim .chezmoiignore
chezmoi edit ~/.bashrc ~/.zshrc
nvim shell_common/bash_zsh_common.sh
nvim shell_local/*
nvim shell_common/bash_zsh_common.sh
nvim shell_common/bash_zsh_common.sh
nvim shell_common/bash_zsh_common.sh shell_local/bash_darwin shell_local/zsh_darwin
nvim shell_local/bash_darwin shell_local/zsh_darwin shell_local/bash_zsh_common_darwin.sh
cd shell_local
git mv bash_darwin bash_darwin.sh.tmpl
git mv zsh_darwin zsh_darwin.sh.tmpl
nvim bash_darwin.sh.tmpl zsh_darwin.sh.tmpl ../dot_zshrc.tmpl
chezmoi apply
```

```text
chezmoi: .bashrc: template: dot_bashrc.tmpl:13:5:
executing "dot_bashrc.tmpl" at <include "shell_local/zsh_darwin">:
error calling include: open /Users/blitterated/.local/share/chezmoi/shell_local/zsh_darwin: no such file or directory
```


Whoops, forgot to add `.sh.tmpl` to `include "shell_local/zsh_darwin"` in `dot_zshrc.tmpl`.


```sh
nvim dot_zshrc.tmpl dot_bashrc.tmpl
chezmoi apply
```

```text
diff --git a/.bashrc b/.bashrc
index 09d966e75d13d6cb7652c22b09fd3c826f5e3f41..3e65225f42730fe164bf8b3ca12b499b03f9a6c2 100644
...
diff --git a/.zshrc b/.zshrc
index c70b2328b096dcaeb5c56cbf4dc54b973017c17b..3ea5bf71e70671ca71a5061fdad187c1807e8de8 100644
```


It rendered correctly, but `include` just copies file contents. I got the raw contents of the template files with the template code instead of the executed template results. I changed from calling `include` to calling `template`.

```sh
nvim dot_zshrc.tmpl dot_bashrc.tmpl
chezmoi apply
```

```text
chezmoi: .bashrc: template: dot_bashrc.tmpl:18:14:
executing "dot_bashrc.tmpl" at <{{template "shell_local/bash_darwin.sh.tmpl"}}>:
template "shell_local/bash_darwin.sh.tmpl" not defined
```


I checked that the template files were in the right location, and they were. So I applied the changes again.

```sh
nvim dot_zshrc.tmpl dot_bashrc.tmpl
chezmoi apply
```

```text
chezmoi: .bashrc: template: dot_bashrc.tmpl:18:14:
executing "dot_bashrc.tmpl" at <{{template "./bash_darwin.sh.tmpl"}}>:
template "./bash_darwin.sh.tmpl" not defined
```


Same issue. I followed some documentation and moved the template files to the `.chezmoitemplates` directory in the root of the dotfiles repo directory. The `tree` results show that the template files were moved out of the directory.

```sh
cd shell_local
mkdir .chezmoitemplates
mv *.sh.tmpl .chezmoitemplates
tree
```

```text
.
├── bash_zsh_common_darwin.sh
├── README.md
└── work_google_cloud.sh
```


Here's the `tree` listing for the `.chezmoitemplates` directory.

```sh
t -a
```

```text
.
├── .chezmoitemplates
│   ├── bash_darwin.sh.tmpl
│   └── zsh_darwin.sh.tmpl
├── bash_zsh_common_darwin.sh
├── README.md
└── work_google_cloud.sh
```


Like a dumbass, I used `mv` to move files instead of `git mv`. I fixed that up to retain git history, and applied the changes again.

```sh
nvim ../shell_common/bash_zsh_common.sh
mv .chezmoitemplates/*.sh.tmpl .
git mv *.sh.tmpl .chezmoitemplates
cd .chezmoitemplates
nvim *
cd ..
cd ..
nvim dot_bashrc.tmpl dot_zshrc.tmpl
chezmoi apply
```

```text
chezmoi: .bashrc: template: dot_bashrc.tmpl:18:14:
executing "dot_bashrc.tmpl" at <{{template "bash_darwin.sh.tmpl"}}>:
template "bash_darwin.sh.tmpl" not defined
```


I wound up moving the templates into a `shell_local` directory in `chezmoitemplates`.

```sh
nvim dot_bashrc.tmpl dot_zshrc.tmpl
chezmoi apply
```

```text
chezmoi: .bashrc: template: dot_bashrc.tmpl:18:14:
executing "dot_bashrc.tmpl" at <{{template "shell_local/bash_darwin.sh.tmpl"}}>:
template "shell_local/bash_darwin.sh.tmpl" not defined
```


Some fiddling with file paths and a retry.

```sh
nvim dot_bashrc.tmpl dot_zshrc.tmpl
chezmoi apply
```

```text
chezmoi: .bashrc: template: dot_bashrc.tmpl:18:14:
executing "dot_bashrc.tmpl" at <{{template "./shell_local/bash_darwin.sh.tmpl"}}>:
template "./shell_local/bash_darwin.sh.tmpl" not defined
```


Applying with `-v` didn't give any extra information.

```sh
chezmoi apply -v
```

```text
chezmoi: .bashrc: template: dot_bashrc.tmpl:18:14:
executing "dot_bashrc.tmpl" at <{{template "./shell_local/bash_darwin.sh.tmpl"}}>:
template "./shell_local/bash_darwin.sh.tmpl" not defined
```


I found out that `template` comes with Go's `text/template` library, but chezmoi has its own call called `includeTemplate` so I gave that a try.
[This comment on a chezmoi GitHub issue](https://github.com/twpayne/chezmoi/issues/3334#issuecomment-1809212274) pointed me in that direction.

```sh
nvim dot_bashrc.tmpl dot_zshrc.tmpl
chezmoi apply -v
```

```text
chezmoi: .bashrc: template: dot_bashrc.tmpl:18:5:
executing "dot_bashrc.tmpl" at <includeTemplate "./shell_local/bash_darwin.sh.tmpl">:
error calling includeTemplate: open /Users/blitterated/.local/share/chezmoi/shell_local/bash_darwin.sh.tmpl:
no such file or directory
```


Next, I moved the `*.sh.tmpl` out of `.chezmoitemplates/` back to the root `shell_local` directory.

```sh
cd shell_local
mv .chezmoitemplates/*.sh.tmpl .
chezmoi apply
```

```text
chezmoi: .bashrc: template: dot_bashrc.tmpl:18:5:
executing "dot_bashrc.tmpl" at <includeTemplate "./shell_local/bash_darwin.sh.tmpl">:
error calling includeTemplate: ./shell_local/bash_darwin.sh.tmpl:9:3:
executing "./shell_local/bash_darwin.sh.tmpl" at <include "./bash_zsh_common_darwin.sh">:
error calling include: open /Users/blitterated/.local/share/chezmoi/bash_zsh_common_darwin.sh:
no such file or directory
```


I patched up file paths I missed in the templates, and it finally worked!

```sh
nvim *.sh.tmpl
chezmoi apply -v
```

```text
diff --git a/.bashrc b/.bashrc
index 3e65225f42730fe164bf8b3ca12b499b03f9a6c2..c2a3c347119bf65f1203baae17eb118bc24e1130 100644
--- a/.bashrc
+++ b/.bashrc
@@ -32,8 +32,8 @@
...
diff --git a/.zshrc b/.zshrc
index 3ea5bf71e70671ca71a5061fdad187c1807e8de8..f5072e69417a640f1d5824220e635a06a1d8caaf 100644
--- a/.zshrc
+++ b/.zshrc
@@ -32,8 +32,8 @@
...
```


--------------------------------------------------------------------------------

### Files in Source Directory Prior to Going Multi-Machine

| Config                  |
| ----------------------- |
| `chezmoi.toml`          |
| `.chezmoiignore`        |


| Templates               |
| ----------------------- |
| `dot_bashrc.tmpl`       |
| `dot_zshrc.tmpl`        |
| `machine_local/macOS/bashrc.tmpl` |
| `machine_local/macOS/zshrc.tmpl` |


| Dot Files               |
| ----------------------- |
| `dot_bash_profile`      |
| `dot_bcrc`              |
| `dot_gemrc`             |
| `dot_gitconfig`         |
| `dot_gitignore_global`  |
| `dot_pryrc`             |
| `dot_psqlrc`            |
| `dot_tmux.conf`         |
| `dot_vimrc`             |
| `dot_zprofile`          |
| `dot_config/nvim/**`    |
| `dot_config/starship.toml`                            |
| `machine_local/macOS/bash_zsh_common.sh`              |
| `machine_local/macOS/STM32CubeProg.sh`                |
| `machine_local/macOS/work_google_cloud_zsh.sh`        |
| `shell_common/bash_zsh_common.sh`                     |
| `Windows/PowerShell/Microsoft.PowerShell_profile.ps1` |


| Worry About These Later               | Description |
| ------------------------------------- | ----------- |
| `README.md`                           | dotfile repo README. |
| `__lib/source_files.sh`               | A shell script that `source`s all scripts<br/>in a given directory when `source`d itself. |
| `machine_local/README.md`             | Description of what files go in the `machine_local` directory. |
| `Windows/link_powershell_configs.ps1` | Windows configs. Currently incorrectly pathed for chezmoi. |


--------------------------------------------------------------------------------

### Find the MacBook Pro 2021 M1 Keyboard's Identifiers

Get a list of `system_profiler`'s available DataTypes.

```sh
system_profiler -listDataTypes
```

```text
Available Datatypes:
SPParallelATADataType
SPUniversalAccessDataType
SPSecureElementDataType
SPApplicationsDataType
SPAudioDataType
SPBluetoothDataType
SPCameraDataType
SPCardReaderDataType
SPiBridgeDataType
SPDeveloperToolsDataType
SPDiagnosticsDataType
SPDisabledSoftwareDataType
SPDiscBurningDataType
SPEthernetDataType
SPExtensionsDataType
SPFibreChannelDataType
SPFireWireDataType
SPFirewallDataType
SPFontsDataType
SPFrameworksDataType
SPDisplaysDataType
SPHardwareDataType
SPInstallHistoryDataType
SPInternationalDataType
SPLegacySoftwareDataType
SPNetworkLocationDataType
SPLogsDataType
SPManagedClientDataType
SPMemoryDataType
SPNVMeDataType
SPNetworkDataType
SPPCIDataType
SPParallelSCSIDataType
SPPowerDataType
SPPrefPaneDataType
SPPrintersSoftwareDataType
SPPrintersDataType
SPConfigurationProfileDataType
SPRawCameraDataType
SPSASDataType
SPSerialATADataType
SPSPIDataType
SPSmartCardsDataType
SPSoftwareDataType
SPStartupItemDataType
SPStorageDataType
SPSyncServicesDataType
SPThunderboltDataType
SPUSBDataType
SPNetworkVolumeDataType
SPAirPortDataType
```

Dump the output of all available DataTypes into one file.

```sh
system_profiler SPParallelATADataType SPUniversalAccessDataType SPSecureElementDataType SPApplicationsDataType SPAudioDataType SPBluetoothDataType SPCameraDataType SPCardReaderDataType SPiBridgeDataType SPDeveloperToolsDataType SPDiagnosticsDataType SPDisabledSoftwareDataType SPDiscBurningDataType SPEthernetDataType SPExtensionsDataType SPFibreChannelDataType SPFireWireDataType SPFirewallDataType SPFontsDataType SPFrameworksDataType SPDisplaysDataType SPHardwareDataType SPInstallHistoryDataType SPInternationalDataType SPLegacySoftwareDataType SPNetworkLocationDataType SPLogsDataType SPManagedClientDataType SPMemoryDataType SPNVMeDataType SPNetworkDataType SPPCIDataType SPParallelSCSIDataType SPPowerDataType SPPrefPaneDataType SPPrintersSoftwareDataType SPPrintersDataType SPConfigurationProfileDataType SPRawCameraDataType SPSASDataType SPSerialATADataType SPSPIDataType SPSmartCardsDataType SPSoftwareDataType SPStartupItemDataType SPStorageDataType SPSyncServicesDataType SPThunderboltDataType SPUSBDataType SPNetworkVolumeDataType SPAirPortDataType | tee ~/system_profiler_all_datatypes.txt
```

See if there are any hits.

```sh
ggrep -P "0x5AC" system_profiler_all_datatypes.txt 
ggrep -P "0x343" system_profiler_all_datatypes.txt 
```

There are, but it's difficult to determine for which DataTypes.

Write the output of each DataType into its own file.

```sh
sp_out=( $(system_profiler -listDataTypes) )
sp_datatypes=("${sp_out[@]:2}")

idx=0
for dt in "${sp_datatypes[@]}"; do
  echo "${idx}: ${dt}"
  system_profiler $dt | tee "${dt}.txt"
  ((idx=idx+1))
done
```

Use `rg` to find matches.

```sh
rg -i "0x5AC" *.txt
rg -i "0x343" *.txt
```

They're in `SPLogsDataType.txt`. That's not very useful. It's a dump of a dump of something else.

May need to live with manually updating `mbp_only_complex_mods.json` for Karabiner.


--------------------------------------------------------------------------------

### Rabbit hole where I tried to recreate `mkdir -p`

Quick experiment with splitting and iterating a path in shell script.

This was a waste of time, because I'd completely blocked out `mkdir -p` from my mind.


#### Define the path string

```sh
karabiner_complex_config_path="~/.config/karabiner/assets/complex_modifications"
```


#### Splitting the path in bash and zsh

Path splitting in `bash`:

```sh
IFS='/' read -ra cfg_paths <<< "${karabiner_complex_config_path}"
```

Path splitting in `zsh`:

```sh
cfg_paths=( ${(@s:/:)karabiner_complex_config_path} )
```


#### Iterating the array of path names

```sh
idx=0
dir_path=""
for dir in "${cfg_paths[@]}"; do
  ((idx=idx+1))
  $dir_path="${dir_path}/${dir}"
  $local:dir_exists=[ -d "${dir_path}" ] && "already exists" || "is creatable"
  echo "${idx}: ${dir_path} ${dir_exists}"
done
```


#### Oops!

...and then I remembered `mkdir -p`

*~fin.*


--------------------------------------------------------------------------------

### File permission prefixes


#### Drop into the source directory

```sh
cd "$(chezmoi source-path)"
```


#### Generate test files

Run the following in `irb` or `pry` to see what permissions `chezmoi apply` generates.

```ruby
def make_chezmoi_file_permission_test_files()
  (1..3).sum([]) do |n|
    #["executable", "private", "readonly"]
    #["private", "readonly", "executable"]
    ["private", "readonly", "executable", "dot"]
    .combination(n)
    .to_a
  end.each.with_index do |ary, idx|
    #test_fname = "dot_#{ary.join("_")}_test#{"%02i" % idx}"
    #test_fname = "#{ary.join("_")}_dot_test#{"%02i" % idx}"
    test_fname = "#{ary.join("_")}_test#{"%02i" % idx}"
    #test_fname = "#{ary.reverse.join("_")}_test#{"%02i" % idx}"
    File.open(test_fname, "w") { |f| f.write(test_fname) }
  end

  puts "Test files written to current directory: \"#{Dir.pwd}\"\n\n"
end

make_chezmoi_file_permission_test_files
```


#### Check generated files' permissions

```sh
chezmoi apply
ls -l .*_test??
```

```text
.rw-r--r--@ 38 blitterated 23 Oct 01:10 .executable_private_readonly_test06
.rw-r--r--@ 29 blitterated 23 Oct 01:10 .executable_private_test03
.rw-r--r--@ 30 blitterated 23 Oct 01:10 .executable_readonly_test04
.rw-r--r--@ 21 blitterated 23 Oct 01:10 .executable_test00
.rw-r--r--@ 27 blitterated 23 Oct 01:10 .private_readonly_test05
.rw-r--r--@ 18 blitterated 23 Oct 01:10 .private_test01
.rw-r--r--@ 19 blitterated 23 Oct 01:10 .readonly_test02
```

*__WTF?!?!__*

Maybe it's because the `dot_` prefix needs to be last, not first. 

Altered `make_chezmoi_file_permission_test_files()` to move it to the last prefix spot, and reran the test.

```ruby
    test_fname = "#{ary.join("_")}_dot_test#{"%02i" % idx}"
```

```text
.rwxr-xr-x@   21 peteyoung 23 Oct 14:24 .test00
.rw-------@   18 peteyoung 23 Oct 14:24 .test01
.r--r--r--@   19 peteyoung 23 Oct 14:24 .test02
.r--------@   27 peteyoung 23 Oct 14:24 .test05
.rwxr-xr-x@   29 peteyoung 23 Oct 14:24 private_dot_test03
.rwxr-xr-x@   38 peteyoung 23 Oct 14:24 private_readonly_dot_test06
.rwxr-xr-x@   30 peteyoung 23 Oct 14:24 readonly_dot_test04
```

03, 04, and 06 are not being processed correctly. 

Tried it without the `dot_` prefix beingin the mix.

```ruby
    test_fname = "#{ary.join("_")}_test#{"%02i" % idx}"
```

```text
.rwxr-xr-x@ 34 peteyoung 23 Oct 17:46 private_readonly_test06
.rwxr-xr-x@ 25 peteyoung 23 Oct 17:46 private_test03
.rwxr-xr-x@ 26 peteyoung 23 Oct 17:46 readonly_test04
.rwxr-xr-x@ 17 peteyoung 23 Oct 17:46 test00
.rw-------@ 14 peteyoung 23 Oct 17:46 test01
.r--r--r--@ 15 peteyoung 23 Oct 17:46 test02
.r--------@ 23 peteyoung 23 Oct 17:46 test05
```

03, 04, and 06 are still not being processed correctly. 

Maybe it's the order of the prefixes?
I tried reversing the list of prefixes to see if changing prefix' order made a difference.

```ruby
    test_fname = "#{ary.reverse.join("_")}_test#{"%02i" % idx}"
```

```text
.r--r--r--@ 34 peteyoung 23 Oct 18:05 private_executable_test06
.r--r--r--@ 23 peteyoung 23 Oct 18:05 private_test05
.rwxr-xr-x@ 17 peteyoung 23 Oct 18:05 test00
.rw-------@ 14 peteyoung 23 Oct 18:05 test01
.r--r--r--@ 15 peteyoung 23 Oct 18:05 test02
.rwx------@ 25 peteyoung 23 Oct 18:05 test03
.r-xr-xr-x@ 26 peteyoung 23 Oct 18:05 test04
```

Interestingly, we got 03 and 04, but lost 05.
Let's compare the original source files with the last batch.

| Generated Source Files             | Generated Configs       | Reverse Generated Configs | Reverse Generated Source Files     |
| ---------------------------------- | ----------------------- | ------------------------- | ---------------------------------- |
| executable_test00                  | test00                  | test00                    | executable_test00                  |
| private_test01                     | test01                  | test01                    | private_test01                     |
| readonly_test02                    | test02                  | test02                    | readonly_test02                    |
| executable_private_test03          | private_test03          | test03                    | private_executable_test03          |
| executable_readonly_test04         | readonly_test04         | test04                    | readonly_executable_test04         |
| private_readonly_test05            | test05                  | private_test05            | readonly_private_test05            |
| executable_private_readonly_test06 | private_readonly_test06 | private_executable_test06 | readonly_private_executable_test06 |

Looking at 03 and 04, it appears `private_` and `readonly` need to go before `executable_`.
And looking at 05, it appears that `private_` needs to go before `readonly`. 
And don't forget, all the above need to go before `dot_`.

Let's try what we've discovered with the source attributes.

```ruby
    ["private", "readonly", "executable"]
...
    test_fname = "#{ary.join("_")}_test#{"%02i" % idx}"
```

```text
.rw-------@ 14 peteyoung 24 Oct 00:29 test00
.r--r--r--@ 15 peteyoung 24 Oct 00:29 test01
.rwxr-xr-x@ 17 peteyoung 24 Oct 00:29 test02
.r--------@ 23 peteyoung 24 Oct 00:29 test03
.rwx------@ 25 peteyoung 24 Oct 00:29 test04
.r-xr-xr-x@ 26 peteyoung 24 Oct 00:29 test05
.r-x------@ 34 peteyoung 24 Oct 00:29 test06
```

That looks good!
Let's check the contents of the files.

```sh
for i in {0..6}; do echo "test0${i}: $(cat test0${i})"; done
```

```text
test00: private_test00
test01: readonly_test01
test02: executable_test02
test03: private_readonly_test03
test04: private_executable_test04
test05: readonly_executable_test05
test06: private_readonly_executable_test06
```

Hell Yeah!
Now for one last test that adds the `dot_` prefix back into the mix

```ruby
    ["private", "readonly", "executable", "dot"]
```

Then list and somewhat sort the files.

```sh
ls -1 (.|)test?? | sort
```

```text
.test03
.test06
.test08
.test09
.test11
.test12
.test13
test00
test01
test02
test04
test05
test07
test10
```

That looks promising.
Let's try using ruby with a regex to list and sort the files.

Here's a monster one-liner for the shell.

```sh
ruby -e 'Dir.glob("{*,.*}").select { |file| file =~ /\.?test\d{2}/ }.sort_by { |fn| fn.match(/\.?test(\d{2})/)[1].to_i }.each { |fn| puts "#{File.stat(fn).mode.to_s(8)[-3..-1].ljust(6)}#{fn.ljust(10)}#{File.read(fn)}" }'
```

*- or -*

Run this in `pry`.

```ruby
rgx = /\.?test(\d{2})/
Dir.glob("{*,.*}")
   .select  { |fn| fn =~ rgx }
   .sort_by { |fn| fn.match(rgx)[1].to_i }
   .each do |fn|
      mode = File.stat(fn).mode.to_s(8)[-3..-1]
      srcf = File.read(fn)
      puts "#{mode.ljust(6)}#{fn.ljust(10)}#{srcf}"
   end
nil
```

```text
600   test00    private_test00
444   test01    readonly_test01
755   test02    executable_test02
644   .test03   dot_test03
400   test04    private_readonly_test04
700   test05    private_executable_test05
600   .test06   private_dot_test06
555   test07    readonly_executable_test07
444   .test08   readonly_dot_test08
755   .test09   executable_dot_test09
500   test10    private_readonly_executable_test10
400   .test11   private_readonly_dot_test11
700   .test12   private_executable_dot_test12
555   .test13   readonly_executable_dot_test13
```

*__HELL YEAH!!!__*


#### Delete test config files chezmoi wrote to `$HOME`

```sh
rm ~/.*_test??
```


#### Delete generated files from the source directory

```sh
cd "$(chezmoi source-path)"
rm ./dot_*_test??
```


#### File Permissions Table

This table should help make how to use the file permission and dotfile source attributes clearer.

<table>
  <thead>
    <tr>
      <th colspan="4">chezmoi Source Attribute</th>
      <th colspan="4"><code>$HOME</code></th>
    <tr>
      <th>Private</th>
      <th>Readonly</th>
      <th>Executable</th>
      <th>Dotfile</th>
      <th>Long Mode</th>
      <th>Mode</th>
      <th>File Name</th>
      <th>Source File Name</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td><strong>X</strong></td>
      <td>&nbsp;</td>
      <td>&nbsp;</td>
      <td>&nbsp;</td>
      <td><code>rw-------</code></td>
      <td>600</td>
      <td><code>test00</code></td>
      <td><code>private_test00</code></td>
    </tr>
    <tr>
      <td>&nbsp;</td>
      <td><strong>X</strong></td>
      <td>&nbsp;</td>
      <td>&nbsp;</td>
      <td><code>r--r--r--</code></td>
      <td>444</td>
      <td><code>test01</code></td>
      <td><code>readonly_test01</code></td>
    </tr>
    <tr>
      <td>&nbsp;</td>
      <td>&nbsp;</td>
      <td><strong>X</strong></td>
      <td>&nbsp;</td>
      <td><code>rwxr-xr-x</code></td>
      <td>755</td>
      <td><code>test02</code></td>
      <td><code>executable_test02</code></td>
    </tr>
    <tr>
      <td>&nbsp;</td>
      <td>&nbsp;</td>
      <td>&nbsp;</td>
      <td><strong>X</strong></td>
      <td><code>rw-r--r--</code></td>
      <td>644</td>
      <td><code>.test03</code></td>
      <td><code>dot_test03</code></td>
    </tr>
    <tr>
      <td><strong>X</strong></td>
      <td><strong>X</strong></td>
      <td>&nbsp;</td>
      <td>&nbsp;</td>
      <td><code>r--------</code></td>
      <td>400</td>
      <td><code>test04</code></td>
      <td><code>private_readonly_test04</code></td>
    </tr>
    <tr>
      <td><strong>X</strong></td>
      <td>&nbsp;</td>
      <td><strong>X</strong></td>
      <td>&nbsp;</td>
      <td><code>rwx------</code></td>
      <td>700</td>
      <td><code>test05</code></td>
      <td><code>private_executable_test05</code></td>
    </tr>
    <tr>
      <td><strong>X</strong></td>
      <td>&nbsp;</td>
      <td>&nbsp;</td>
      <td><strong>X</strong></td>
      <td><code>rw-------</code></td>
      <td>600</td>
      <td><code>.test06</code></td>
      <td><code>private_dot_test06</code></td>
    </tr>
    <tr>
      <td>&nbsp;</td>
      <td><strong>X</strong></td>
      <td><strong>X</strong></td>
      <td>&nbsp;</td>
      <td><code>r-xr-xr-x</code></td>
      <td>555</td>
      <td><code>test07</code></td>
      <td><code>readonly_executable_test07</code></td>
    </tr>
    <tr>
      <td>&nbsp;</td>
      <td><strong>X</strong></td>
      <td>&nbsp;</td>
      <td><strong>X</strong></td>
      <td><code>r--r--r--</code></td>
      <td>444</td>
      <td><code>.test08</code></td>
      <td><code>readonly_dot_test08</code></td>
    </tr>
    <tr>
      <td>&nbsp;</td>
      <td>&nbsp;</td>
      <td><strong>X</strong></td>
      <td><strong>X</strong></td>
      <td><code>rwxr-xr-x</code></td>
      <td>755</td>
      <td><code>.test09</code></td>
      <td><code>executable_dot_test09</code></td>
    </tr>
    <tr>
      <td><strong>X</strong></td>
      <td><strong>X</strong></td>
      <td><strong>X</strong></td>
      <td>&nbsp;</td>
      <td><code>r-x------</code></td>
      <td>500</td>
      <td><code>test10</code></td>
      <td><code>private_readonly_executable_test10</code></td>
    </tr>
    <tr>
      <td><strong>X</strong></td>
      <td><strong>X</strong></td>
      <td>&nbsp;</td>
      <td><strong>X</strong></td>
      <td><code>r--------</code></td>
      <td>400</td>
      <td><code>.test11</code></td>
      <td><code>private_readonly_dot_test11</code></td>
    </tr>
    <tr>
      <td><strong>X</strong></td>
      <td>&nbsp;</td>
      <td><strong>X</strong></td>
      <td><strong>X</strong></td>
      <td><code>rwx------</code></td>
      <td>700</td>
      <td><code>.test12</code></td>
      <td><code>private_executable_dot_test12</code></td>
    </tr>
    <tr>
      <td>&nbsp;</td>
      <td><strong>X</strong></td>
      <td><strong>X</strong></td>
      <td><strong>X</strong></td>
      <td><code>r-xr-xr-x</code></td>
      <td>555</td>
      <td><code>.test13</code></td>
      <td><code>readonly_executable_dot_test13</code></td>
    </tr>
  </tbody>
</table>


Here's the Ruby script for generating table rows above from source directory filenames.

```ruby
SourceAttrs = [ "private_", "readonly_", "executable_", "dot_" ].freeze

LongForms = { 0 => "---", 4 => "r--", 5 => "r-x", 6 => "rw-", 7 => "rwx" }.freeze

def filter_and_sort(files)
  rgx = /\.?test(\d{2})/
  files.select { |fn| fn =~ rgx }.sort_by { |fn| fn.match(rgx)[1].to_i }
end

def make_chezmoi_source_attribute_table_rows(files)

  filter_and_sort(files).each do |fname|
    src_fname = File.read(fname) # test file's contents are its source file name.
    mode = File.stat(fname).mode.to_s(8)[-3..-1]
    perms = mode.chars.map { |n| LongForms[n.to_i] }.join

    sa_cells = SourceAttrs.map do |sa_prefix|
      if src_fname.include?(sa_prefix)
        "<td><strong>X</strong></td>" else
        "<td>&nbsp;</td>" end
    end

    ind = ' ' * 2

    tbl_cells = (sa_cells + [
      "<td><code>#{perms}</code></td>",
      "<td>#{mode}</td>",
      "<td><code>#{fname}</code></td>",
      "<td><code>#{src_fname}</code></td>"
    ]).join("\n#{ind*3}")

    puts [
      "#{ind*2}<tr>",
      "#{ind}#{tbl_cells}",
      "</tr>"
    ].join("\n#{ind*2}")
  end
end

make_chezmoi_source_attribute_table_rows Dir.glob("{*,.*}")
```


--------------------------------------------------------------------------------

















## Resources

* chezmoi Documentation
    * [User Guide](https://www.chezmoi.io/user-guide/command-overview/)
    * [Reference](https://www.chezmoi.io/reference/)
        * [Config file](https://www.chezmoi.io/reference/configuration-file/)
            * [Config file settings, a.k.a. Variables](https://www.chezmoi.io/reference/configuration-file/variables/)
        * [Filename prefixes and suffixes, a.k.a. Attributes](https://www.chezmoi.io/reference/source-state-attributes/)
        * [Script filename prefixes and suffixes, a.k.a. Hooks](https://www.chezmoi.io/reference/configuration-file/hooks/)
        * [Symbolic links](https://www.chezmoi.io/reference/target-types/#symbolic-links)
            * [Symlink mode](https://www.chezmoi.io/reference/target-types/#symlink-mode)
        * [Commands](https://www.chezmoi.io/reference/commands/)
* Video
    * Chezmoi
        * [Automating Development Environments with Ansible & Chezmoi](https://www.youtube.com/watch?v=P4nI1VhoN2Y)
        * [Chris Titus Tech: Easily moving Linux installs](https://www.youtube.com/watch?v=x6063EuxfEA)
        * [Singularity Club: The ultimate dotfiles setup](https://www.youtube.com/watch?v=-RkANM9FfTM)
        * [chezmoi: Organize your dotfiles across multiple computers](https://www.youtube.com/watch?v=L_Y3s0PS_Cg)
    * Gnu Stow
        * [typecraft: NEVER lose dotfiles again with GNU Stow](https://www.youtube.com/watch?v=NoFiYOqnC4o)
        * [Dreams of Autonomy: Stow has forever changed the way I manage my dotfiles](https://www.youtube.com/watch?v=y6XCebnB9gs)
        * [Manage Your Dotfiles Like A Superhero](https://www.youtube.com/watch?v=FHuwzbpTTo0)
        * [DevOps Toolbox: ~/.dotfiles 101: A Zero to Configuration Hero Blueprint](https://www.youtube.com/watch?v=WpQ5YiM7rD4)
        * [System Crafters: Give Your Dotfiles a Home with GNU Stow](https://www.youtube.com/watch?v=CxAT1u8G7is)
    * dotfiles
        * [System Crafters: How to Create a Dotfiles Folder](https://www.youtube.com/watch?v=gibqkbdVbeY)
