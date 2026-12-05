# bashful

My dotfiles for Fedora + GNOME: short bash commands, nano config, and notes on the keyboard shortcuts I use

## Install

```bash
git clone https://github.com/issaanita/bashful
cd bashful
./install.sh
source ~/.bashrc
```

## Uninstall

```bash
./uninstall.sh
```

## If you ever got lost

| Command                                    | What it shows                                             |
| ------------------------------------------ | --------------------------------------------------------- |
| `zxf`                                      | every command                                             |
| `zx` or `xz` or `xyz` or `zxy` or `HELPME` | most used commands (you really can't fat finger this one) |

## It's really that simple

```
bashful/
├── install.sh            symlinks
├── uninstall.sh          removes the symlinks
├── commands/             one theme bash functions per file
├── home/                 dotfiles
│   ├── .bashrc.d/        shell settings
│   └── .nanorc           nano config
└── keyboard_shortcuts/   notes on GNOME shortcuts
    ├── custom/           added myself
    └── standard/         built in worth remembering
```

## Keyboard shortcuts

These are both custom shortcuts I wrote and small don't-forget-notes about built-in standard GNOME shortcuts that I human-grepped from [GNOME Help](https://help.gnome.org/gnome-help/shell-keyboard-shortcuts.html) and human-sedded into this repository

> **human-grep** _(verb, informal)_
>
> The manual process of searching through one or more sources to identify and extract relevant information without using the `grep` command itself.
>
> **human-sed** _(verb, informal)_
>
> The manual process of editing, transforming, refining, restructuring extracted information without using the `sed` command itself.

The installer doesn't apply the custom shortcuts so to use them add them yourself under Settings → Keyboard → Custom Shortcuts.

## Cool people read notes

- Built for Fedora `dnf`, `flatpak` and GNOME.
- !! `u2u` and friends use `sudo` !!
- Add a command: drop a `.sh` file in `commands/` and run `./install.sh` again
- Add a dotfile: put it in `home/` then run `./install.sh` again.
- Add a command: `zxf` is built automatically from `## @doc` comments so you can easily add a command without needing to keep track of updating any menu:

```bash
## @doc really cool method
totallysafe() {
    sudo echo "do cool things";
}
```
