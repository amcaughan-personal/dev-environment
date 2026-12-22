#!/usr/bin/env bash
# Installs the dotfiles for the current user; safe to run again.
#   - ~/.bashrc sources dotfiles/bashrc.sh
#   - ~/.vimrc links to dotfiles/vimrc (an existing file is kept as ~/.vimrc.before-dotfiles)
#   - each skill in skills/ is linked where coding agents look for them
# VS Code and the devcontainer CLI run this in every dev container (their dotfiles
# setting); on a new machine, clone this repo and run it once.
set -euo pipefail

here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

line=". \"$here/dotfiles/bashrc.sh\""

if ! grep -qxF "$line" "$HOME/.bashrc" 2>/dev/null; then
  printf '\n# Personal shell setup (github.com/amcaughan-personal/dev-environment)\n%s\n' "$line" >> "$HOME/.bashrc"
fi

if [[ -e "$HOME/.vimrc" && ! -L "$HOME/.vimrc" ]]; then
  mv "$HOME/.vimrc" "$HOME/.vimrc.before-dotfiles"
fi
ln -sfn "$here/dotfiles/vimrc" "$HOME/.vimrc"

# Most agents read ~/.agents/skills; Claude Code has its own folder. Skills are linked one by one,
# so any others installed there stay as they are.
for dir in "$HOME/.agents/skills" "$HOME/.claude/skills"; do
  mkdir -p "$dir"
  for link in "$dir"/*; do # links to skills since removed or renamed here
    if [[ -L "$link" && ! -e "$link" && "$(readlink "$link")" == "$here/skills/"* ]]; then rm "$link"; fi
  done
  for skill in "$here"/skills/*/; do
    target="$dir/$(basename "$skill")"
    if [[ -e "$target" && "$(readlink "$target")" != "$here/skills/"* ]]; then
      echo "skipped $target: a different skill has that name" >&2
    else
      ln -sfn "${skill%/}" "$target"
    fi
  done
done

echo "dotfiles and skills from $here installed"
