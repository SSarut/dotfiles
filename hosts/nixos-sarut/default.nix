{
  config,
  pkgs,
  ...
}: {
  imports = [
    ./hardware-configuration.nix

    ../../modules/nixos/boot.nix
    ../../modules/nixos/networking.nix
    ../../modules/nixos/graphics.nix
    ../../modules/nixos/desktop.nix
    ../../modules/nixos/virtualisation.nix
    ../../modules/nixos/services.nix
    ../../modules/nixos/users.nix
    ../../modules/nixos/maintenance.nix
    ../../modules/nixos/bluetooth.nix
  ];

  networking.hostName = "nixos-sarut";

  time.timeZone = "Asia/Bangkok";

  nix.settings.experimental-features = ["nix-command" "flakes"];

  nixpkgs.config.allowUnfree = true;

  environment.systemPackages = with pkgs; [
    vim # Emergency editor
    wget # Downloads
    git # Version control
    gcc # C compiler
    pciutils # lspci command
    playerctl
  ];

  system.stateVersion = "25.11";
}
