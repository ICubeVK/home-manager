{ pkgs, ...}:

let user = "icubevk";
in
{
  programs.kitty.enable = true; # required for the default Hyprland config

  # Enable and configure Hyprland
  wayland.windowManager.hyprland = {
    enable = true;
    /*If you use the Home Manager module, make sure to disable systemd
      integration, as it conflicts with UWSM.*/
    systemd.enable = false;
  };

  xdg.configFile."hypr" = {
    source = /home/${user}/.config/hypr;
    recursive = true;
  };

  home.pointerCursor = {
    gtk.enable = true;
    # x11.enable = true;
    package = pkgs.bibata-cursors;
    name = "Bibata-Modern-Classic";
    size = 16;
  };

  /* theme
  gtk = {
    enable = true;

    theme = {
      package = pkgs.flat-remix-gtk;
      name = "Flat-Remix-GTK-Grey-Darkest";
    };

    iconTheme = {
      package = pkgs.adwaita-icon-theme;
      name = "Adwaita";
    };

    font = {
      name = "Sans";
      size = 11;
    };
  };
  */
}