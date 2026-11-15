#!/usr/bin/env bash
# Symlink every file under ./home into $HOME. Existing real files are moved to <file>.pre-dotfiles.
#   ./install.sh            link everything
#   ./install.sh --adopt    if a live file is a regular file (e.g. an app replaced the symlink),
#                           copy it back into the repo first, then relink
#   ./install.sh --dry-run  print actions only
set -euo pipefail
cd "$(dirname "$0")"
ADOPT=0; DRY=0
for a in "$@"; do case $a in --adopt) ADOPT=1;; --dry-run) DRY=1;; *) echo "unknown flag $a"; exit 2;; esac; done
run() { if ((DRY)); then echo "+ $*"; else "$@"; fi; }
git config core.hooksPath .githooks 2>/dev/null || true
find home -type f ! -name .DS_Store | while IFS= read -r src; do
  rel="${src#home/}"; dst="$HOME/$rel"; abs="$PWD/$src"
  run mkdir -p "$(dirname "$dst")"
  if [[ -L "$dst" && "$(readlink "$dst")" == "$abs" ]]; then continue; fi
  if [[ -e "$dst" && ! -L "$dst" ]]; then
    if ((ADOPT)); then run cp -p "$dst" "$abs"; run rm "$dst"
    else run mv "$dst" "$dst.pre-dotfiles"; echo "backed up $dst"; fi
  elif [[ -L "$dst" ]]; then run rm "$dst"; fi
  run ln -s "$abs" "$dst"; echo "linked $rel"
done
