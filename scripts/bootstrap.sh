#!/usr/bin/env bash
# Fresh-machine setup. Safe to re-run. Order: dotfiles (public) -> dotfiles-private.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
clone() { [[ -d "$2/.git" ]] || git clone "$1" "$2"; }

command -v brew >/dev/null || /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
brew bundle --file="$ROOT/Brewfile"

# oh-my-zsh + theme + plugins
[[ -d ~/.oh-my-zsh ]] || RUNZSH=no KEEP_ZSHRC=yes sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
C=~/.oh-my-zsh/custom
clone https://github.com/romkatv/powerlevel10k.git            $C/themes/powerlevel10k
clone https://github.com/zsh-users/zsh-autosuggestions.git    $C/plugins/zsh-autosuggestions
clone https://github.com/zsh-users/zsh-syntax-highlighting.git $C/plugins/zsh-syntax-highlighting

# tmux plugin manager + tmuxifier
clone https://github.com/tmux-plugins/tpm   ~/.tmux/plugins/tpm
clone https://github.com/jimeh/tmuxifier.git ~/.tmuxifier

# nvim config lives in its own repo (kickstart fork)
clone https://github.com/kyleholmes-thrive/kickstart.nvim.git ~/.config/nvim

"$ROOT/install.sh"
echo "Next: open tmux and press prefix + I to install plugins; run p10k configure only if the prompt looks wrong."
echo "Then clone dotfiles-private and run its install.sh."
