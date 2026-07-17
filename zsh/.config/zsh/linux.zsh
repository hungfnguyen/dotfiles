if command -v xdg-open >/dev/null 2>&1; then
  export BROWSER="xdg-open"
fi

copy() {
  if command -v wl-copy >/dev/null 2>&1; then
    wl-copy "$@"
  elif command -v xclip >/dev/null 2>&1; then
    xclip -selection clipboard "$@"
  else
    echo "copy: install wl-clipboard or xclip" >&2
    return 1
  fi
}
