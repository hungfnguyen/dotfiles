mkcd() {
  mkdir -p "$1" && cd "$1"
}

extract() {
  if [[ ! -f "$1" ]]; then
    echo "extract: file not found: $1" >&2
    return 1
  fi

  case "$1" in
    *.tar.bz2) tar xjf "$1" ;;
    *.tar.gz) tar xzf "$1" ;;
    *.tar.xz) tar xJf "$1" ;;
    *.tar) tar xf "$1" ;;
    *.tbz2) tar xjf "$1" ;;
    *.tgz) tar xzf "$1" ;;
    *.zip) unzip "$1" ;;
    *.gz) gunzip "$1" ;;
    *.bz2) bunzip2 "$1" ;;
    *.xz) unxz "$1" ;;
    *) echo "extract: unsupported archive: $1" >&2; return 1 ;;
  esac
}
