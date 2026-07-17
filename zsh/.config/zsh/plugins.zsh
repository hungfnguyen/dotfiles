ZINIT_HOME="${XDG_DATA_HOME}/zinit/zinit.git"

if [[ -r "${ZINIT_HOME}/zinit.zsh" ]]; then
  source "${ZINIT_HOME}/zinit.zsh"

  zinit ice depth=1
  zinit light zsh-users/zsh-completions
else
  [[ -o interactive ]] && print -P "%F{yellow}zinit is not installed. Run ./scripts/install-macos.sh or ./scripts/install-ubuntu.sh from dotfiles.%f"
fi
