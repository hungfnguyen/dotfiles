# dotfiles

```text
Ghostty -> zsh -> tmux -> Neovim
```

## Install

macOS:

```sh
./scripts/install-macos.sh
stow --target="$HOME" ghostty zsh tmux nvim git
```

Ubuntu/Debian:

```sh
./scripts/install-ubuntu.sh
stow --target="$HOME" zsh tmux nvim git
```

Restart terminal after `stow`.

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
- If `stow` conflicts, back up the existing file first.
