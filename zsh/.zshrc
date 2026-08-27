# Keep this file small. Tool-specific shell config lives in ~/.config/zsh.

export ZDOTDIR="${ZDOTDIR:-$HOME}"
export XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
export XDG_DATA_HOME="${XDG_DATA_HOME:-$HOME/.local/share}"
export XDG_CACHE_HOME="${XDG_CACHE_HOME:-$HOME/.cache}"

ZSH_CONFIG_DIR="${XDG_CONFIG_HOME}/zsh"

source "${ZSH_CONFIG_DIR}/exports.zsh"
source "${ZSH_CONFIG_DIR}/options.zsh"
[[ -f "${ZSH_CONFIG_DIR}/plugins.zsh" ]] && source "${ZSH_CONFIG_DIR}/plugins.zsh"
source "${ZSH_CONFIG_DIR}/completion.zsh"
source "${ZSH_CONFIG_DIR}/aliases.zsh"
source "${ZSH_CONFIG_DIR}/functions.zsh"

case "$(uname -s)" in
  Darwin)
    [[ -f "${ZSH_CONFIG_DIR}/macos.zsh" ]] && source "${ZSH_CONFIG_DIR}/macos.zsh"
    ;;
  Linux)
    [[ -f "${ZSH_CONFIG_DIR}/linux.zsh" ]] && source "${ZSH_CONFIG_DIR}/linux.zsh"
    ;;
esac

[[ -f "${ZSH_CONFIG_DIR}/prompt.zsh" ]] && source "${ZSH_CONFIG_DIR}/prompt.zsh"
[[ -f "${ZSH_CONFIG_DIR}/post-plugins.zsh" ]] && source "${ZSH_CONFIG_DIR}/post-plugins.zsh"

# Local machine-only overrides. This file is intentionally not tracked.
[[ -f "$HOME/.zshrc.local" ]] && source "$HOME/.zshrc.local"

true
# Added by dbt Fusion extension (ensure dbt binary dir on PATH)
if [[ ":$PATH:" != *":$HOME/.local/bin:"* ]]; then
  export PATH="$HOME/.local/bin:$PATH"
fi
# Added by dbt Fusion extension
alias dbtf="$HOME/.local/bin/dbt"

# opencode
export PATH="$HOME/.opencode/bin:$PATH"
