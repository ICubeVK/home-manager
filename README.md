> [!IMPORTANT]
> This repo might become slightly out of date as things change fast. Please check official documentation for NixOS and home-manager to make sure you're doing things right. See [#Useful Links](#useful-links) for more info and learning resources you might be interested in.

# My HM Configuration
## Overview
This is a standalone Home Manager configuration for `icubevk`, managed as a Nix flake. It defines my personal development environment, including my Wayland compositor (Hyprland), desktop shell (Serpantinum), and a carefully curated selection of tools and applications.

The configuration is designed to be reproducible, portable, and declarative - everything is defined in Nix expressions (except that zsh-init script) and can be applied consistently across systems.

## Table of contents
- [Overview](#overview)
- [Screenshots](#screenshots)
- [What do you get?](#what-do-you-get)
- [Usage](#usage)
    - [Prerequisites](#prerequisites)
        - [Required Packages](#required-packages)
        - [Required Settings](#required-settings)
    - [Installation](#installation)
    - [Post-Installation](#post-installation)
- [Aliases](#aliases)
    - [From zsh.nix](#aliases-from-zshnix)
    - [From zsh-init.sh](#aliases-from-zsh-initsh)
- [Contributing](#contributing)
- [License](#license)
- [Useful Links](#useful-links)

## Screenshots
Coming soon! (are they needed?)

## What do you get?
| Package / extension | Description                                                              | Docs |
|---------------------|--------------------------------------------------------------------------|---------------|
| **Hyprland**        | Wayland compositor providing window management and compositing           | [GitHub](https://github.com/hyprwm/Hyprland) \| [Wiki](https://wiki.hyprland.org/) |
| **Serpantinum**     | Desktop shell built on Serpentine with custom enhancements               | [GitHub](https://github.com/ilyamiro/serpantinum) |
| **oh-my-zsh**       | Zsh framework providing plugins and themes                               | [GitHub](https://github.com/ohmyzsh/ohmyzsh) |
| **Starship**        | Cross-shell prompt engine for fast, beautiful prompts                    | [GitHub](https://github.com/starship/starship) \| [Docs](https://starship.rs/) |
| **Direnv**          | Environment variable management based on directory context               | [GitHub](https://github.com/direnv/direnv) |

> [!NOTE] 
> The complete list of packages can be found in [packages.md](packages.md)  

## Usage

### Prerequisites

#### Required Packages

| Package            | Purpose                                       | Documentation |
|--------------------|-----------------------------------------------|---------------|
| **Nix**            | Package manager and NixOS infrastructure      | [Download Guide](https://nixos.org/download.html) |
| **Home Manager**   | Nix module for user environment configuration | [Installation Manual](https://nix-community.github.io/home-manager/installation.html#ch-installation) |
| **zsh**            | Shell for the configuration                   | [GitHub](https://github.com/zsh-users/zsh) |

#### Required Settings

**`nix-command` and `flakes` experimental features**:

- **For standalone Nix** (non-NixOS): Add to `~/.config/nix/nix.conf`:
	```
	experimental-features = nix-command flakes
	```
- **For NixOS**: Add to `configuration.nix`:
	```nix
	nix.settings.experimental-features = "nix-command flakes";
	```


### Installation

> [!CAUTION] 
> Please back up your files before!

```bash
# Clone this configuration to ~/.config/home-manager/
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
# Open zsh or source the shell to apply environment changes
zsh
source ~/.zshrc

# If you see terminal notifications, the setup is completed!
```

> [!CAUTION] 
> **Applying this Home Manager configuration will NOT change your default shell.**
> 
> The `programs.zsh.enable = true;` setting in `zsh.nix` only configures zsh for the user's environment once zsh is already your default shell.

## Aliases
Shortcuts to useful commands in zsh.
### From zsh.nix

| Alias  | Description                                                     | Full command |
|--------|-----------------------------------------------------------------|--------------|
| `ls`   | List files with icons and human-readable sizes                  | `eza -h --icons=always` |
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

> [!NOTE] 
> This setup includes **aliases** for NixOS management, 
> remove them manually if you do not need them

## Contributing

This is my personal daily setup, so I don't accept contributions. However, you can suggest things I should try!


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
