{ config, pkgs, ... }: 
let user = "icubevk";
in
{
  # Home Manager needs a bit of info about you and the state version
  home.username = "icubevk";
  home.homeDirectory = "/home/icubevk";
  home.stateVersion = "26.05"; # Match your current NixOS version

  # Put user-level packages here
  home.packages = with pkgs; [
    firefox
    vscodium
    kitty
  ];

  imports =
  [
    ./hyprland.nix
  ];

  # Let Home Manager manage itself
  programs.home-manager.enable = true;
}