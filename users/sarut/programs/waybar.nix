{ ... }:

{
  programs.waybar = {
    enable = true;
    settings = {
      mainBar = {
        layer = "top";
        position = "top";
        modules-left = ["hyprland/workspaces" "hyprland/window"];
        modules-center = ["clock"];
        modules-right = ["pulseaudio" "network" "custom/power"];
        
        # Hyprland workspaces with app names
        "hyprland/workspaces" = {
          format = "{id}:{windows}";
          format-window-separator = " ";
          window-rewrite-default = "";
          window-rewrite = {
            # Map class names to icons/names
            "kitty" = "";
            "firefox" = "";
            "zen-browser" = "";
            "code" = "󰨞";
            "Code" = "󰨞";
            "vscode" = "󰨞";
            "vesktop" = "󰙯";
            "discord" = "󰙯";
            "steam" = "󰓓";
            "nautilus" = "󰉋";
            "libreoffice" = "󰈙";
            "inkscape" = "";
            "pavucontrol" = "";
            "btop" = "";
            "class<kitty> title<nvim.*>" = ""; # nvim in kitty
          };
          on-click = "activate";
        };
        
        # Optional: Show active window title
        "hyprland/window" = {
          format = "{}";
          max-length = 50;
          separate-outputs = true;
        };
        
        "custom/power" = {
          format = " ⏻ ";
          tooltip = false;
          on-click = "systemctl poweroff";
        };
        
        "clock" = {
          format = "{:%H:%M}";
          format-alt = "{:%Y-%m-%d %H:%M:%S}";
          tooltip-format = "<tt><small>{calendar}</small></tt>";
        };
        
        "pulseaudio" = {
          format = "{volume}% {icon}";
          format-muted = "🔇";
          format-icons = {
            default = ["" "" ""];
          };
          on-click = "pavucontrol";
        };
        
        "network" = {
          format-wifi = " {signalStrength}%";
          format-ethernet = "🌐";
          format-disconnected = "⚠";
          tooltip-format = "{ifname}: {ipaddr}";
        };
      };
    };
    
    # Optional: Add custom CSS styling
    style = ''
      * {
        font-family: "JetBrainsMono Nerd Font";
        font-size: 14px;
      }
      
      window#waybar {
        background-color: rgba(26, 27, 38, 0.9);
        color: #cdd6f4;
      }
      
      #workspaces button {
        padding: 0 8px;
        color: #cdd6f4;
      }
      
      #workspaces button.active {
        background-color: rgba(205, 214, 244, 0.2);
        color: #89b4fa;
      }
      
      #workspaces button.urgent {
        background-color: #f38ba8;
        color: #1e1e2e;
      }
      
      #window {
        margin-left: 10px;
        color: #89dceb;
      }
      
      #clock,
      #pulseaudio,
      #network,
      #custom-power {
        padding: 0 10px;
      }
    '';
  };
}
