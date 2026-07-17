#!/usr/bin/env bash
set -euo pipefail

case "$(uname -s)" in
  Darwin)
    exec "$(dirname "$0")/install-macos.sh"
    ;;
  Linux)
    exec "$(dirname "$0")/install-ubuntu.sh"
    ;;
  *)
    echo "Unsupported OS: $(uname -s)" >&2
    exit 1
    ;;
esac
