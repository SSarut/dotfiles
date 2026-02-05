
{ pkgs, ... }:

{
  # Docker configuration
  virtualisation.docker = {
    enable = true;
    enableOnBoot = true;
  };
  
  # Make docker-compose available system-wide
  environment.systemPackages = with pkgs; [
    docker-compose
  ];
  
}
