{ ... }:

{
  # Automatic garbage collection
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 7d";
  };
  
  # Optimize nix store automatically
  nix.optimise = {
    automatic = true;
    dates = [ "weekly" ];
  };
  
  # Limit number of generations to keep in boot menu
  boot.loader.systemd-boot.configurationLimit = 10;
}
