export BROWSER="open"

copy() {
  pbcopy "$@"
}

paste() {
  pbpaste "$@"
}
