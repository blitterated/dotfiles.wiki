# gopass

## Install `gopass`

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


## Setup `gpg`

Remember, `gpg` was installed alongside `gopass` above.

### Create a new key pair with `gpg`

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


### Editing the key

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


## Setup `gopass`

By default, `gopass` uses `git` and `gpg`.

Filesystem Locations:

| Name           | Filesystem Location                     |
| -------------- | --------------------------------------- |
| Password Store | `$HOME/.local/share/gopass/stores/root` |
| Configuration  | `$HOME/.config/gopass/config`           |


### Initialize a new store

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


### Create a new secret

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
```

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

__UPDATE:__ Turns out it is doable by editing the store's filesystem directly.


## Synch gopass store between machines

### On machine #1

Always good to see what's in (the) store.

```sh
gopass ls
```

```text
gopass
├── API/
│   ├── GEMINI_API_KEY
│   ├── HOMEBREW_GITHUB_API_TOKEN
│   └── SIFI_OPEN_AI
├── S3/
│   ├── S3KEY
│   └── S3SECRET
└── apps/
    └── Parallels
```

Rund the `sync` command, which is essentially a `git push`.

```sh
gopass sync
```

```text
🚥 Syncing with all remotes ...
[<root>]
   gitfs pull and push ... OK (no changes)
   done
✅ All done
```


### On machine #2

As above, it's always good to see what's in (the) store.

It turns out that doing so also triggers a pull!


```sh
gopass ls
```

```text
🚥 Syncing with all remotes ...
[<root>]
   gitfs pull and push ... OK (Added 1 entries)
   done
✅ All done
gopass
├── API/
│   ├── GEMINI_API_KEY
│   ├── HOMEBREW_GITHUB_API_TOKEN
│   └── SIFI_OPEN_AI
├── S3/
│   ├── S3KEY
│   └── S3SECRET
└── apps/
    └── Parallels
```


## References

* gopass
    * [gopass README](https://github.com/gopasspw/gopass/blob/master/README.md)
    * [gopass SETUP](https://github.com/gopasspw/gopass/blob/master/docs/setup.md)
    * [`gopass insert`](https://www.youtube.com/watch?v=EB9cW9RjiSs&t=717s)
    * [Issue #4188: Repetitive password typing using gopass with age backend](https://github.com/twpayne/chezmoi/discussions/4188)
* [bluefin-chezmoi-gopass-labs workshop](https://github.com/jamesfreeman959/bluefin-chezmoi-gopass-labs/tree/main)
    * [Lab 4: Managing Secrets with Gopass](https://github.com/jamesfreeman959/bluefin-chezmoi-gopass-labs/blob/main/lab-4-gopass.md)
    * [Lab 5: Managing Dotfiles with Chezmoi](https://github.com/jamesfreeman959/bluefin-chezmoi-gopass-labs/blob/main/lab-5-chezmoi.md)
* [Andrew Tropin: Dev Team Secrets with gpg, git and gopass](https://www.youtube.com/watch?v=EB9cW9RjiSs)


# Appendix

## TODO

* [`gopass mounts`](https://www.youtube.com/watch?v=EB9cW9RjiSs&t=601s)



## Issue Triage

### Issues with `gopass` and `gopassRaw` functions

| chezmoi cmd | shell cmd |
| ----------- | --------- |
| `gopass`    | `/opt/homebrew/bin/gopass show --password apis/HOMEBREW_GITHUB_API_TOKEN` |
| `gopassRaw` | `/opt/homebrew/bin/gopass show --noparsing apis/HOMEBREW_GITHUB_API_TOKEN` |

__NOTE:__ One way to see the shell command associated with the chezmoi gopass function is to misspell the password name.

#### Template result using `gopass`

Template line:

```sh
export HOMEBREW_GITHUB_API_TOKEN="{{ gopass "apis/HOMEBREW_GITHUB_API_TOKEN" }}"
```

Transformation by `chezmoi apply`:

```text
export HOMEBREW_GITHUB_API_TOKEN="apis/HOMEBREW_GITHUB_API_TOKEN/"
```

#### Template result using `gopassRaw`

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

#### Triage Steps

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


### Triage "gpg: WARNING: server 'keyboxd' is older than us"

Started getting a persistent warning after updating gpg through Homebrew:

```sh
gopass show API/GEMINI_API_KEY
```

```text
gpg: WARNING: server 'keyboxd' is older than us (2.5.18 < 2.5.20)
gpg: WARNING: server 'keyboxd' is older than us (2.5.18 < 2.5.20)
Secret: API/GEMINI_API_KEY

AIis5uchJu1CyJa22MySn3ez38locKPumpzUpIQ
```

The fix is to kill the `keyboxd` daemon and let `gpg` restart it.

```sh
gpgconf --kill keyboxd
gopass show API/GEMINI_API_KEY
```

```text
Secret: API/GEMINI_API_KEY

AIis5uchJu1CyJa22MySn3ez38locKPumpzUpIQ
```

#### References

* [Pablo Brasero Moreno - WARNING: server ‘gpg-agent’ is older than us](https://blog.pablobm.com/2017/05/30/warning-server-gpg-agent-is-older-than-us/)


### Triage "gpg: Note: database_open 134217901 waiting for lock (held by 5217)"

Tried to run `cz apply` after a hard reset from a kernel panic. Some `gpg` lock files were left behing and needed to be deleted.

```sh
cz apply
```

```text
gpg: Note: database_open 134217901 waiting for lock (held by 5217) ...
gpg: Note: database_open 134217901 waiting for lock (held by 5217) ...
gpg: Note: database_open 134217901 waiting for lock (held by 5217) ...
gpg: Note: database_open 134217901 waiting for lock (held by 5217) ...
gpg: Note: database_open 134217901 waiting for lock (held by 5217) ...
gpg: keydb_search failed: Operation timed out
gpg: public key decryption failed: No secret key
gpg: decryption failed: No secret key
❌ Decryption failed: exit status 2
```

It can be replicated directly with `gpg` itself.

```sh
gpg --list-secret-keys --keyid-format=long
```

```text
gpg: Note: database_open 134217901 waiting for lock (held by 5217) ...
gpg: Note: database_open 134217901 waiting for lock (held by 5217) ...
gpg: Note: database_open 134217901 waiting for lock (held by 5217) ...
gpg: Note: database_open 134217901 waiting for lock (held by 5217) ...
gpg: Note: database_open 134217901 waiting for lock (held by 5217) ...
gpg: keydb_search_first failed: Operation timed out
```

Look for lingering lock files.

```sh
find ~/.gnupg -name "*.lock"
```

```text
/Users/pete/.gnupg/public-keys.d/pubring.db.lock
```

```sh
find ~/.gnupg -name ".#*"
```

```text
/Users/pete/.gnupg/public-keys.d/.#lk0x0000000102b244d0.petes-MBP.5217
```

Remove the lock files.

```sh
find ~/.gnupg -name "*.lock" -delete
find ~/.gnupg -name ".#*" -delete
```

Restart related services.

```sh
gpgconf --kill gpg-agent
gpgconf --kill keyboxd
```

Verify the fix.

```sh
gpg --list-secret-keys --keyid-format=long
```

```text
[keyboxd]
---------
sec   rot13/A1B2C3B00B53F210 2026-01-18 [SC] [expires: 2031-01-17]
      57F6BC39F53CC7323F21067EAC7DC3AC66935FF2
uid                 [ultimate] Pete Young (Blitterated) <blitterated@proton.me>
ssb   rot13/F23F102642D83BC9 2026-01-18 [E] [expires: 2031-01-17]
      69BCB44EFF6672D19D62C9A380965D8097174736
```
