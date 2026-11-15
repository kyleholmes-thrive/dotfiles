# --- p10k instant prompt (must stay near the top) ---
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# --- PATH ---
export PATH="/usr/local/bin:/usr/local/sbin:$PATH"
export PATH="$HOME/.local/bin:$PATH"
command -v npm >/dev/null && export PATH="$(npm config get prefix)/bin:$PATH"
export PATH="$HOME/.tmuxifier/bin:$PATH"

# --- oh-my-zsh ---
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="powerlevel10k/powerlevel10k"
plugins=(git zsh-autosuggestions zsh-syntax-highlighting)
source $ZSH/oh-my-zsh.sh
unalias gc ga gaa gcb 2>/dev/null

# --- aliases ---
alias c='clear'
alias mkdir='mkdir -pv'
alias .2='cd ../..'
alias .3='cd ../../..'
alias .4='cd ../../../..'
alias .5='cd ../../../../..'
alias caf='caffeinate -d'
alias cl='claude'
alias gcm='git checkout main'
alias gp='git pull'
alias glo='git log --oneline'
alias gs='git status'

# --- functions ---
mkcd() { mkdir -pv "$1" && cd "$1" }
# fuzzy-focus an aerospace window
sf() { aerospace list-windows --all | fzf --prompt="Window > " | awk '{print $1}' | xargs -I {} aerospace focus --window-id {}; }
gcb () { git checkout -b "$1" }
gc() { git checkout "$1"; }
gpo() { git push -u origin "$1" }

# --- tmuxifier, conda, p10k ---
eval "$(tmuxifier init -)"
__conda_setup="$('/opt/anaconda3/bin/conda' 'shell.zsh' 'hook' 2> /dev/null)"
if [ $? -eq 0 ]; then
    eval "$__conda_setup"
else
    if [ -f "/opt/anaconda3/etc/profile.d/conda.sh" ]; then
        . "/opt/anaconda3/etc/profile.d/conda.sh"
    else
        [ -d /opt/anaconda3/bin ] && export PATH="/opt/anaconda3/bin:$PATH"
    fi
fi
unset __conda_setup
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

unalias claude 2>/dev/null

# --- machine/work-specific config lives in a private repo ---
[[ -f ~/.zshrc.local ]] && source ~/.zshrc.local
