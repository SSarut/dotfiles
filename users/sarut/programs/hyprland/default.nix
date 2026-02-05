{...}: {
  wayland.windowManager.hyprland = {
    enable = true;

    # Merge all config modules
    settings =
      (import ./monitors.nix)
      // (import ./keybinds.nix)
      // (import ./inputs.nix)
      // (import ./aesthetic.nix)
      // (import ./autostart.nix)
      // (import ./windows.nix)
      // {
        # Environment variables
        env = [
          "XCURSOR_SIZE,24"
          "HYPRCURSOR_SIZE,24"
        ];

        # Additional exec-once
        "exec-once" = [
          "waybar"
          "hyprpaper"
          "dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP"
        ];
      };
  };
}
