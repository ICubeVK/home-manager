{ pkgs, ... }: 
let user = "icubevk";
in
{
  # Home Manager needs a bit of info about you and the state version
  home.username = user;
  home.homeDirectory = "/home/${user}";
  home.stateVersion = "26.05"; # Match your current NixOS version

  # Put user-level packages here
  home.packages = with pkgs; [
    # TUI
    yazi

    # GUI
    firefox
    vscodium
    kitty
    obsidian
    prismlauncher
  ];

  imports =
  [
    ./hyprland.nix
    ./zsh.nix
    ./serpantinum.nix
  ];

  # Let Home Manager manage itself
  programs.home-manager.enable = true;
}