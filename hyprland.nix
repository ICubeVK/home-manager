{ ... }:
{
  # Enable and configure Hyprland
  wayland.windowManager.hyprland = {
    enable = true;

    # disabling systemd integration, it conflicts with UWSM.
    systemd.enable = false;
  };
}