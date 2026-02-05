{pkgs, ...}: {
  # Enable Bluetooth
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true; # Power on Bluetooth adapter on boot

    # Bluetooth settings
    settings = {
      General = {
        Enable = "Source,Sink,Media,Socket";
        Experimental = true; # Enable experimental features
      };
    };
  };

  # Bluetooth manager (GUI for managing Bluetooth devices)
  services.blueman.enable = true;

  # Bluetooth packages
  environment.systemPackages = with pkgs; [
    bluez # Bluetooth protocol stack
    bluez-tools # Bluetooth utilities
  ];
}
