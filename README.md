# ❄️ nixos-config

My NixOS configurations — from a UTM gaming/AI VM to whatever comes next.

## Machines

| Host | What it is | Status |
|------|-----------|--------|
| `nixos` (VM) | UTM/QEMU aarch64 VM — gaming & AI workloads, Noctalia desktop | ✅ running |
| `nixvm` | The Mac side: `ssh nixvm` alias → VM | ✅ working |
| PC | Future NixOS build (gaming/AI) | 🔜 planned |
| Home server | May switch to NixOS someday | 💭 someday |

## Layout

```
.
├── flake.nix              # nixos-26.11, helium, home-manager, luciole (cachix)
├── configuration.nix      # top-level: boot, net, locale, desktop, nix
├── hardware-configuration.nix
└── modules/
    ├── apps/personal.nix      # git, btop, kitty, zed, fastfetch, helium
    ├── customisation/
    │   └── neovim/            # nvim + nvim-tree, nixos-cfg shortcut
    ├── home.nix               # home-manager: theming (kitty/starship/fastfetch)
    ├── noctalia/              # Noctalia shell + Umbriel compositor + Luciole + greeter
    ├── user.nix               # user account: groups (wheel), per-user packages
    ├── vm/
    │   ├── guest.nix          # qemu-guest-agent + spice-vdagent
    │   └── zram.nix           # compressed swap (OOM safety net)
    └── zsh.nix                # zsh + starship + fzf + bat + nerd font
```

## Quick start (on a NixOS machine)

```bash
# from a clone of this repo
sudo nixos-rebuild switch --flake .#nixos
```

## Theming

Pastel Powerline everywhere — same palette across:
- **kitty** (colors inline in `modules/home.nix`)
- **starship** (`pastel-powerline` preset, generated at build time)
- **fastfetch** (custom `config.jsonc` with matching key colors)
- **fzf** (custom `FZF_DEFAULT_OPTS`)
- **nerd font**: Caskaydia Cove

## Notes

- `luciole` input intentionally has **no** `nixpkgs.follows` — it tracks the project's Cachix binary cache
- `umbriel` is built with `doCheck = false` (colorimetry test fails in sandbox, all targets compile)
- `helium` is only available when built through the flake (graceful skip otherwise)
- All packages are free-licensed — no `allowUnfree` needed
- VM has a static IP (`192.168.0.222`) via NetworkManager `ensureProfiles` — update `configuration.nix` + Mac `~/.ssh/config` if the subnet changes

---

*Built on NixOS 26.11 "Zokor" (aarch64), KDE Plasma + Noctalia/Umbriel Wayland.*
