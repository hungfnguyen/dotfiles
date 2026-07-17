autoload -Uz vcs_info colors
colors

zstyle ':vcs_info:git:*' formats ' %F{green}(%b)%f'
zstyle ':vcs_info:*' enable git

precmd() {
  vcs_info
}

PROMPT='%F{cyan}%~%f${vcs_info_msg_0_} %F{green}❯%f '
RPROMPT='%(?..%F{red}%?%f)'
