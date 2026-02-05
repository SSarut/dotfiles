{ pkgs, ... }:

{
  # X Server (needed for compatibility with some apps)
  services.xserver.enable = true;
  
  # Hyprland Wayland compositor
  programs.hyprland.enable = true;
  programs.xwayland.enable = true;
  
  # Display Manager (GDM)
  services.displayManager = {
    gdm.enable = true;
    defaultSession = "hyprland";
    autoLogin = {
      enable = true;
      user = "sarut";
    };
  };
  
  # Audio via PipeWire
  services.pipewire = {
    enable = true;
    pulse.enable = true;  # PulseAudio compatibility
  };
  
  # RealtimeKit for audio priority
  security.rtkit.enable = true;
  
  # Desktop utilities
  environment.systemPackages = with pkgs; [
    libgbm      # Graphics buffer management
    hyprpaper   # Wallpaper daemon for Hyprland
    dunst       # Notification daemon
  ];
  
  # Fonts
  fonts = {
    packages = with pkgs; [
      noto-fonts       # Google's Noto font family
      tlwg             # Thai fonts
    ];
    
    fontconfig = {
      enable = true;
      defaultFonts = {
        serif = [ "Noto Serif" "Noto Sans Thai" ];
        sansSerif = [ "Noto Sans" "Noto Sans Thai" ];
        monospace = [ "Noto Sans Mono" ];
      };
    };
  };
}
