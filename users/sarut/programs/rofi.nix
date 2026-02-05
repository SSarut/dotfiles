{ pkgs, ... }:

{
  programs.rofi = {
    enable = true;
    
    # Use Wayland-native rofi
    package = pkgs.rofi;
    
    # Basic configuration
    # You can add themes and settings later
    # extraConfig = {
    #   modi = "drun,run,window";
    #   show-icons = true;
    # };
  };
}
