
{ ... }:

{
  programs.kitty = {
    enable = true;
    
    # Kitty configuration
    settings = {
      font_family = "JetBrainsMono Nerd Font";
      font_size = 12;
      
      background_opacity = "0.70";
      
    };
    
    # extraConfig = ''
    #   # Your custom kitty config
    # '';
  };
}
