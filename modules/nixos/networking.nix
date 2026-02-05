{ ... }:

{
  # Network Manager for easy network configuration
  networking.networkmanager.enable = true;
  
  # Firewall configuration
  networking.firewall = {
    enable = true;
    # Trust Tailscale interface (no firewall on VPN traffic)
    trustedInterfaces = [ "tailscale0" ];
  };

  # SSH server for remote access
  services.openssh = {
    enable = true;
    settings = {
      X11Forwarding = true;
      X11DisplayOffset = 10;
    };
  };

  # Tailscale VPN
  services.tailscale = {
    enable = true;
    useRoutingFeatures = "client";
  };
  
  # Ensure network is ready before starting dependent services
  systemd.services.systemd-networkd-wait-online.enable = true;
}
