> [!IMPORTANT]
> This repo might become slightly out of date as things change fast. Please check official documentation for NixOS and home-manager to make sure you're doing things right. See [#Useful Links](#useful-links) for more info and learning resources you might be interested in.

# My HM Configuration
## Overview
This is a standalone Home Manager configuration for `icubevk`, managed as a Nix flake. It defines my personal development environment, including my Wayland compositor (Hyprland), desktop shell (Serpantinum), and a carefully curated selection of tools and applications.

The configuration is designed to be reproducible, portable, and declarative - everything is defined in Nix expressions and can be applied consistently across systems.

## Screenshots
Nothing yet, but maybe I'll add something.

## Main Tech Stack

| Tool               | Description                                                              | Docs |
|--------------------|--------------------------------------------------------------------------|---------------|
| **NixOS**          | Package management and system configuration                              | [Manual](https://nixos.org/manual/nixos/stable/) |
| **Nix**            | Package manager for Linux - declarative, reproducible package management | [Manual](https://nixos.org/manual/nix/stable/) |
| **Home Manager**   | User-level package and environment management                            | [Docs](https://home-manager.page/) |
| **Hyprland**       | Wayland compositor providing window management and compositing           | [GitHub](https://github.com/hyprwm/Hyprland) \| [Wiki](https://wiki.hyprland.org/) |
| **Serpantinum**    | Desktop shell built on Serpentine with custom enhancements               | [GitHub](https://github.com/ilyamiro/serpantinum) |
| **Zsh**            | Command-line shell with advanced features                                | [GitHub](https://github.com/zsh-users/zsh) |
| **oh-my-zsh**      | Zsh framework providing plugins and themes                               | [GitHub](https://github.com/ohmyzsh/ohmyzsh) |
| **Starship**       | Cross-shell prompt engine for fast, beautiful prompts                    | [GitHub](https://github.com/starship/starship) \| [Docs](https://starship.rs/) |
| **Direnv**         | Environment variable management based on directory context               | [GitHub](https://github.com/direnv/direnv) |

> [!NOTE] 
> Other packages can be found in [packages.md](packages.md)  

## Usage

### Installation

> [!CAUTION] 
> Please back up your files before!

```bash
# Clone or copy this configuration to ~/.config/home-manager/
mkdir -p ~/.config/home-manager
cd ~/.config/home-manager
nix flake clone github:icubevk/home-manager --dest ~/.config/home-manager

# Substitute the user and host in flake.nix
sed -i "s/icubevk/$USER/g" flake.nix
sed -i "s/citadel/$HOST/g" flake.nix

# Then apply the configuration
home-manager switch --flake $HOME/.config/home-manager#$USER
```

### Post-Installation

After applying the configuration:

```bash
# Source the shell to apply environment changes
source ~/.zshrc

# If you see terminal notifications, the setup is completed!
```

## Aliases

### From zsh.nix

| Alias  | Description                                                     | Full command |
|--------|-----------------------------------------------------------------|--------------|
| `ll`   | List files in long format with icons                            | `eza -la --icons` |
| `grep` | Enable colored grep output                                      | `grep --color=auto` |
| `nrs`  | NixOS rebuild with impure mode and reload                       | `sudo nixos-rebuild switch /etc/nixos --impure && source ~/.zshrc` |
| `hrs`  | Home Manager switch with impure mode and reload                 | `home-manager switch --impure && source ~/.zshrc` |
| `nfs`  | NixOS rebuild with impure mode and reload (flake-based)         | `sudo nixos-rebuild switch --flake /etc/nixos#${host} --impure && source ~/.zshrc` |
| `hfs`  | Home Manager switch with impure mode and reload (flake-based)   | `home-manager switch --flake $HOME/.config/home-manager#${user} --impure && source ~/.zshrc` |
| `nsh`  | Nix shell                                                       | `nix shell` |

### From zsh-init.sh (have reminders)

| Alias | Description                                                      | Full command |
|-------|------------------------------------------------------------------|--------------|
| `ngc` | Nix store garbage collection and optimization (weekly reminder)  | `sudo nix store gc && sudo nix store optimise` |
| `nfu` | NixOS flake store update (weekly reminder)                       | `sudo nix flake update --flake /etc/nixos` |
| `hfu` | Home Manager flake store update (weekly reminder)                | `sudo nix flake update --flake $HOME/.config/home-manager` |
| `ncg` | Remove NixOS/home-manager generations older than 30 days         | `home-manager expire-generations '-30 days' && sudo nix profile wipe-history --profile /nix/var/nix/profiles/system --older-than 30d` |
| `col` | Clear journal logs older than 30 days                            | `sudo journalctl --vacuum-time=30d` |
| `fsa` | Audit failed services                                            | `systemctl --failed` |

## Contributing

It's my own daily setup, so i don't accept contribuions. (You can suggest stuff I should try tho)

## License

This work is licensed under [CC0 1.0 Universal](./LICENSE).

## Useful Links
- [NixOS Manual](https://nixos.org/manual/nixos/stable/)
- [NixOS Wiki](https://wiki.nixos.org/wiki/NixOS_Wiki)
- [Home Manager Documentation](https://home-manager.page/)
- [Hyprland Documentation](https://wiki.hyprland.org/)
- [Serpantinum Documentation](https://github.com/ilyamiro/serpantinum)
- [Nix Flakes Tutorial](https://nixos.wiki/wiki/Flakes)
- [Zsh Manual](https://zsh.sourceforge.net/)
- [Starship Documentation](https://starship.rs/)
