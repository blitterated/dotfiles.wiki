# Set Up pretty-git-prompt

[pretty-git-prompt](https://github.com/TomasTomecek/pretty-git-prompt)


## Installation

### Set up source and targets

```sh
DOT_LOCAL_BIN="${HOME}/.local/bin"
TARGET_PATH="${DOT_LOCAL_BIN}/pretty-git-prompt"
LATEST_VER="$(curl -s "https://api.github.com/repos/TomasTomecek/pretty-git-prompt/releases/latest" | jq -r '.tag_name')"
SOURCE_URL="https://github.com/TomasTomecek/pretty-git-prompt/releases/download/${LATEST_VER}/pretty-git-prompt-${LATEST_VER}-aarch64-apple-darwin"
```


### Set up file paths

```sh
mkdir -p "${DOT_LOCAL_BIN}"
```


### Download the executable from the latest release

```sh
curl -Lo "${TARGET_PATH}" "${SOURCE_URL}"
```


### Make it executable

```sh
chmod 744 "${TARGET_PATH}"
```


### Try it out

```sh
pretty-git-prompt
```

```text
master│✚2
```


## Configuration

Generate a default configuration file.

```sh
pretty-git-prompt create-default-config
```

The file will be created at `${HOME}/.config/pretty-git-prompt.yml`.
