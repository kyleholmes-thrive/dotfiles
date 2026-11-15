# dotfiles (public)

Generic terminal/editor/window-manager config. Work-specific config lives in the private `dotfiles-private` repo, which hooks in through `~/.zshrc.local`.

| Tool | Files under `home/` |
|---|---|
| AeroSpace | `.aerospace.toml` |
| tmux | `.tmux.conf`, `.gitmux.conf`; plugins via tpm |
| Ghostty | `.config/ghostty/config` |
| zsh | `.zshrc`, `.p10k.zsh` (oh-my-zsh + powerlevel10k) |
| Claude/tmux monitor | `.local/bin/claude-*`, `tmux-monitor` |
| git | `.config/git/ignore` |
| nvim | separate repo (`kickstart.nvim` fork), cloned by bootstrap |

## New machine
```sh
git clone <this repo> ~/dotfiles && cd ~/dotfiles
./scripts/bootstrap.sh        # brew bundle, oh-my-zsh, p10k, tpm, tmuxifier, nvim, then install.sh
# then clone dotfiles-private and run its ./install.sh
```

`./install.sh` symlinks each file in `home/` into `$HOME` (existing files are moved to `*.pre-dotfiles`). Use `--dry-run` to preview. If an app replaces a symlink with a real file, run `./install.sh --adopt` to copy it back into the repo.

## Rules
- No tokens, emails, hostnames, or company names in this repo. The `pre-commit` hook (gitleaks, or a regex fallback) blocks obvious secrets; `install.sh` enables it.
- Add new files under `home/` mirroring their `$HOME` path.
