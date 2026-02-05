{
  # Program variables
  "$terminal" = "kitty";
  "$fileManager" = "nautilus";
  "$termFileManager" = "yazi";
  "$menu" = "rofi -show drun";
  "$mainMod" = "ALT SHIFT";

  # Basic keybinds
  bind = [
    "$mainMod, Q, exec, $terminal"
    "$mainMod, C, killactive,"
    "$mainMod, M, exit,"
    "$mainMod, E, exec, $fileManager"
    "$mainMod, T, exec, $terminal -e $termFileManager"
    "$mainMod, V, togglefloating,"
    "$mainMod, R, exec, $menu"
    "$mainMod, P, pseudo,"
    "$mainMod, J, togglesplit,"
    "$mainMod, S, exec, hyprshot --clipboard-only --freeze -m region"

    # Move focus with arrow keys
    "$mainMod, left, movefocus, l"
    "$mainMod, right, movefocus, r"
    "$mainMod, up, movefocus, u"
    "$mainMod, down, movefocus, d"

    # Switch workspaces
    "$mainMod, 1, workspace, 1"
    "$mainMod, 2, workspace, 2"
    "$mainMod, 3, workspace, 3"
    "$mainMod, 4, workspace, 4"
    "$mainMod, 5, workspace, 5"
    "$mainMod, 6, workspace, 6"
    "$mainMod, 7, workspace, 7"
    "$mainMod, 8, workspace, 8"
    "$mainMod, 9, workspace, 9"
    "$mainMod, 0, workspace, 10"

    # Move active window to workspace
    "$mainMod CTRL, 1, movetoworkspace, 1"
    "$mainMod CTRL, 2, movetoworkspace, 2"
    "$mainMod CTRL, 3, movetoworkspace, 3"
    "$mainMod CTRL, 4, movetoworkspace, 4"
    "$mainMod CTRL, 5, movetoworkspace, 5"
    "$mainMod CTRL, 6, movetoworkspace, 6"
    "$mainMod CTRL, 7, movetoworkspace, 7"
    "$mainMod CTRL, 8, movetoworkspace, 8"
    "$mainMod CTRL, 9, movetoworkspace, 9"
    "$mainMod CTRL, 0, movetoworkspace, 10"

    # Scroll through workspaces
    "$mainMod, mouse_down, workspace, e+1"
    "$mainMod, mouse_up, workspace, e-1"
  ];

  # Move/resize windows with mouse
  bindm = [
    "$mainMod, mouse:272, movewindow"
    "$mainMod, mouse:273, resizewindow"
  ];

  # Volume and brightness controls
  bindel = [
    ",XF86AudioRaiseVolume, exec, wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"
    ",XF86AudioLowerVolume, exec, wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"
    ",XF86AudioMute, exec, wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"
    ",XF86AudioMicMute, exec, wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"
    ",XF86MonBrightnessUp, exec, brightnessctl -e4 -n2 set 5%+"
    ",XF86MonBrightnessDown, exec, brightnessctl -e4 -n2 set 5%-"
  ];

  # Media controls
  bindl = [
    ", XF86AudioNext, exec, playerctl next"
    ", XF86AudioPause, exec, playerctl play-pause"
    ", XF86AudioPlay, exec, playerctl play-pause"
    ", XF86AudioPrev, exec, playerctl previous"
  ];
}
