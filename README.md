# ground-floor

The shared **shell floor** — a prezto-free, credential-free `zsh` base plus a modular
behavior layer, designed to be **standalone-usable** on a workstation **and**
**floor-composing** inside a container or ephemeral pod.

## What it is
- **`.zshenv` / `.zshrc`** — a minimal, dependency-free, credential-free base. The PATH
  floor lives in `.zshenv` so non-interactive `ssh host '<cmd>'` still finds your tools.
- **`modules/*.zsh`** — the behavior layer. One concern per file, each independently
  toggleable, sourced so they win over the base. First member: `prompt.zsh` (starship).
- **`starship.toml`** — a generic, font-safe prompt config (no nerd-font dependency).
- **`FLOOR_VERSION`** — bump on any behavior change.

## Design — three layers, strict override order
1. **Baked floor** — this repo's `.zshenv` / `.zshrc` (the credential-free base).
2. **Modules** — `~/.config/dotfiles/modules/*.zsh` (behavior, sourced by the floor).
3. **Override hooks** — `~/.zshenv.local`, `~/.config/dotfiles/local.zsh`,
   `~/.zshrc.local` (sourced last; per-machine/per-user, never clobber the floor).

**Behavior lives in the modules and nowhere else.** Delivery mechanisms — a symlink
manager, Nix/home-manager, a container init — only *deliver the files and install the
binaries*; they don't redefine behavior. Install a prompt binary (e.g. `starship`) and
the matching module lights up; absent it, the floor's bare prompt shows. So a Nix box
and a symlinked box render identically from the same config.

## Why prezto-free
An unconditional `source ~/.zprezto/init.zsh` plus `git@` submodule clones die in a
credential-free environment, leaving a fresh container's shell broken. A framework
(prezto, oh-my-zsh, …) belongs *behind the hooks* as an **optional, guarded** layer —
never the base.

## License
MIT — see [LICENSE](LICENSE).
