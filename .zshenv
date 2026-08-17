# ground-floor .zshenv — the shared shell floor (prezto-free, credential-free).
#
# Read by EVERY zsh, including non-interactive `ssh host '<cmd>'` (which sources
# .zshenv but SKIPS .zshrc). PATH essentials MUST live here or scripted ssh gets
# `command not found` for your tools. This is the credential-free
# floor; a fuller per-user config can layer on top via the override hooks below.

# ~/.local/bin on PATH — user-installed tools live here. Idempotent guard
# so a later per-user zshenv (or a re-source) can't double the entry.
case ":${PATH}:" in
  *":${HOME}/.local/bin:"*) ;;
  *) export PATH="${HOME}/.local/bin:${PATH}" ;;
esac

# user-local env override — sourced by non-interactive shells too, LAST so it wins
# over this baked floor. Drop ~/.zshenv.local; no rebuild/roll/creds needed.
[ -r "${HOME}/.zshenv.local" ] && . "${HOME}/.zshenv.local"
