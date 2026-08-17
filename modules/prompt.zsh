# prompt.zsh — fleet prompt: starship (single cross-shell binary).
#
# First member of the ~/.config/dotfiles/modules/ behavior layer. Guarded: only
# initializes if the `starship` binary is present (delivery installs the binary —
# nix `home.packages`, brew, or a pkg list; the floor only DEFINES the behavior).
# A surface without starship keeps the floor's bare prompt rather than erroring, so
# this module is safe to ship everywhere ahead of the binary landing.
#
# Config: ~/.config/starship.toml (delivered from the floor's starship.toml — generic,
# secret-free, no host/tailnet/org names). Override STARSHIP_CONFIG per surface if needed.
if command -v starship >/dev/null 2>&1; then
  export STARSHIP_CONFIG="${STARSHIP_CONFIG:-${HOME}/.config/starship.toml}"
  eval "$(starship init zsh)"
fi
