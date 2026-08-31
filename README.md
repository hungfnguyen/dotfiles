# dotfiles

```text
Ghostty -> zsh -> tmux -> Neovim
```

## Install

Run one command on macOS or Ubuntu/Debian:

```sh
./scripts/install.sh
```

The installer:

- installs the required packages
- backs up conflicting files to `/tmp/dotfiles-backup-<timestamp>.*`
- deploys the dotfiles with GNU Stow
- sets zsh as the default login shell

Open a new terminal after installation. `/tmp` may be cleared after a reboot, so
move the printed backup directory elsewhere if it needs to be kept long-term.
When a backup is created, the installer also prints the commands needed to remove
the dotfile links and restore the previous files.

## Tools

Core:

```text
ghostty zsh zinit tmux nvim git stow
```

Productivity:

```text
rg fd fzf zoxide jq yq lazygit
```

## Daily

```sh
tmux new -s work
nvim
```

Tmux prefix: `Ctrl-a`

## Notes

- Local overrides: `~/.zshrc.local`, `~/.gitconfig.local`
- Re-running `./scripts/install.sh` is safe; existing dotfile symlinks are reused.
