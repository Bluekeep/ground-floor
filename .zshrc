# ground-floor .zshrc — the shared shell floor for INTERACTIVE shells.
#
# Standalone, prezto-FREE floor for INTERACTIVE shells (no submodules, no creds).
# A fuller per-user config can layer on top via the hooks below. Keep it minimal —
# this only has to make a fresh shell usable.

# PATH floor is in .zshenv (read non-interactively too); re-assert here is harmless.

# --- direnv (guarded: no-op if not installed) ---
if command -v direnv >/dev/null 2>&1; then
  eval "$(direnv hook zsh)"
fi

# --- nvm / node (guarded) ---
export NVM_DIR="${HOME}/.nvm"
[ -s "${NVM_DIR}/nvm.sh" ] && . "${NVM_DIR}/nvm.sh"
[ -s "${NVM_DIR}/bash_completion" ] && . "${NVM_DIR}/bash_completion"

# --- minimal dependency-free prompt (no framework) ---
setopt PROMPT_SUBST
PROMPT='%F{cyan}%n@%m%f %F{yellow}%~%f %# '

# --- sane interactive defaults ---
setopt HIST_IGNORE_DUPS HIST_IGNORE_SPACE SHARE_HISTORY
HISTFILE="${HOME}/.zsh_history"
HISTSIZE=10000
SAVEHIST=10000
bindkey -e

# --- modular behavior layer (the unified-config `modules/`) ---
# Behavior lives in ~/.config/dotfiles/modules/*.zsh, one concern per file, each
# independently toggleable — the single place shell behavior is defined across every
# surface (dotbot / home-manager / pod). Sourced AFTER the bare prompt above (so a
# module like prompt.zsh can override it) but BEFORE the user-local hooks below (so
# ~/.zshrc.local still wins). Guarded: a floor with no modules dir is a clean no-op.
if [ -d "${HOME}/.config/dotfiles/modules" ]; then
  for _m in "${HOME}/.config/dotfiles/modules"/*.zsh(N); do
    [ -r "$_m" ] && . "$_m"
  done
  unset _m
fi

# --- user-local overrides (no image rebuild, no pod roll, no creds) ---
# Sourced LAST so they win over this baked floor. Drop a file and open a new shell.
# ~/.config/dotfiles/local.zsh is the full-dotfiles convention (same file works on
# baseline and full config); ~/.zshrc.local is the simple escape hatch. Survives pod
# restarts IF $HOME is on a persistent volume; otherwise it's live until pod recreate.
[ -r "${HOME}/.config/dotfiles/local.zsh" ] && . "${HOME}/.config/dotfiles/local.zsh"
[ -r "${HOME}/.zshrc.local" ] && . "${HOME}/.zshrc.local"
