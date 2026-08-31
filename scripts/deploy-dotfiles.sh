#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
BACKUP_DIR=""

if (( $# == 0 )); then
  echo "Usage: $0 PACKAGE..." >&2
  exit 1
fi

if ! command -v stow >/dev/null 2>&1; then
  echo "GNU Stow is required before deploying dotfiles." >&2
  exit 1
fi

backup_target() {
  local target="$1"
  local relative_path="$2"

  if [[ -z "$BACKUP_DIR" ]]; then
    BACKUP_DIR="$(mktemp -d "${TMPDIR:-/tmp}/dotfiles-backup-$(date +%Y%m%d-%H%M%S).XXXXXX")"
  fi

  mkdir -p "$BACKUP_DIR/$(dirname "$relative_path")"
  mv "$target" "$BACKUP_DIR/$relative_path"
  echo "Backed up ~/$relative_path"
}

for package in "$@"; do
  package_dir="$DOTFILES_DIR/$package"
  if [[ ! -d "$package_dir" ]]; then
    echo "Unknown stow package: $package" >&2
    exit 1
  fi

  while IFS= read -r -d '' source_path; do
    relative_path="${source_path#"$package_dir/"}"
    parent_path="${relative_path%/*}"
    skip_target=false

    if [[ "$parent_path" != "$relative_path" ]]; then
      current_path=""
      IFS='/' read -r -a path_parts <<< "$parent_path"

      for path_part in "${path_parts[@]}"; do
        current_path="${current_path:+$current_path/}$path_part"
        target_parent="$HOME/$current_path"
        source_parent="$package_dir/$current_path"

        if [[ -L "$target_parent" ]]; then
          if [[ -e "$target_parent" && "$target_parent" -ef "$source_parent" ]]; then
            skip_target=true
            break
          fi
          backup_target "$target_parent" "$current_path"
          mkdir -p "$target_parent"
        elif [[ -e "$target_parent" && ! -d "$target_parent" ]]; then
          backup_target "$target_parent" "$current_path"
          mkdir -p "$target_parent"
        fi
      done
    fi

    if [[ "$skip_target" == true ]]; then
      continue
    fi

    target_path="$HOME/$relative_path"
    if [[ -e "$target_path" || -L "$target_path" ]]; then
      if [[ -e "$target_path" && "$target_path" -ef "$source_path" ]]; then
        continue
      fi
      backup_target "$target_path" "$relative_path"
    fi
  done < <(find "$package_dir" \( -type f -o -type l \) -print0)
done

stow --dir="$DOTFILES_DIR" --target="$HOME" "$@"

zsh_path="$(command -v zsh)"
if [[ "${SHELL:-}" != "$zsh_path" ]]; then
  echo "Setting the default shell to $zsh_path"
  chsh -s "$zsh_path"
fi

echo
echo "Dotfiles installed successfully."
if [[ -n "$BACKUP_DIR" ]]; then
  echo "Previous files were backed up to: $BACKUP_DIR"
  echo "Keep this path if you may need to roll back; /tmp can be cleared after reboot."
  echo "To roll back:"
  printf '  stow --dir=%q --target=%q --delete' "$DOTFILES_DIR" "$HOME"
  printf ' %q' "$@"
  printf '\n  cp -a %q %q\n' "$BACKUP_DIR/." "$HOME/"
fi
echo "Open a new terminal to start zsh."
