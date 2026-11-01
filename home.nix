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
    # style
    kdePackages.breeze
    kdePackages.breeze-icons
    kdePackages.qt6ct
    libsForQt5.qt5ct
    libsForQt5.qtstyleplugin-kvantum
    ubuntu-sans

    # TUI
    yazi
    btop
    llama-cpp-vulkan

    # GUI
    firefox
    vscodium
    kitty
    obsidian
    prismlauncher
    mcpelauncher-ui-qt
    kdePackages.filelight
  ];

  imports = [
    ./hyprland.nix
    ./zsh.nix
    ./serpantinum.nix
    ./qt.nix
  ];

  # Let Home Manager manage itself
  programs.home-manager.enable = true;
}