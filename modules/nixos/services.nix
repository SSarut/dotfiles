{
  pkgs,
  config,
  lib,
  ...
}: let
  # Load secrets (like load_dotenv in Python)
  secrets = import ../../hosts/nixos-sarut/secrets.nix;

  # Generate cloudflared config
  cloudflaredConfig = pkgs.writeText "cloudflared-config.yml" ''
    tunnel: ${secrets.cloudflare.tunnelId}
    credentials-file: /home/sarut/Selfhost/.cloudflared/${secrets.cloudflare.tunnelId}.json

    ingress:
      - hostname: ssh.${secrets.cloudflare.domain}
        service: ssh://localhost:22
      - hostname: affine.${secrets.cloudflare.domain}
        service: http://localhost:3010
      - service: http_status:404
  '';
in {
  # AFFiNE self-hosted service
  systemd.services.affine = {
    description = "AFFiNE Self-Hosted";
    after = ["network-online.target" "docker.service"];
    wants = ["network-online.target"];
    requires = ["docker.service"];
    wantedBy = ["multi-user.target"];

    serviceConfig = {
      Type = "oneshot";
      RemainAfterExit = "yes";
      WorkingDirectory = "/home/sarut/Selfhost/affine";
      ExecStart = "${pkgs.docker-compose}/bin/docker-compose up -d";
      ExecStop = "${pkgs.docker-compose}/bin/docker-compose down";
      User = "sarut";
      Group = "users";
    };
  };

  # Cloudflare Tunnel
  systemd.services.cloudflared-tunnel = {
    enable = true;
    description = "Cloudflare Tunnel";
    after = ["network-online.target"];
    wants = ["network-online.target"];
    wantedBy = ["multi-user.target"];

    serviceConfig = {
      Type = "simple";
      # Use generated config with secrets
      ExecStart = "${pkgs.cloudflared}/bin/cloudflared tunnel --config ${cloudflaredConfig} run";
      Restart = "always";
      RestartSec = "5s";
      User = "sarut";
      Group = "users";
      TimeoutStartSec = "0";
      PrivateNetwork = false;
    };
  };

  services.udev.packages = with pkgs; [
    vial
  ];

  services.ratbagd.enable = true;

  hardware.keyboard.qmk.enable = true;

  # Sunshine game streaming server
  # services.sunshine = {
  #   enable = true;
  #   autoStart = true;
  #   capSysAdmin = false;
  #   openFirewall = false; # Managed by Tailscale
  # };

  # security.wrappers.sunshine = {
  #   owner = "root";
  #   group = "root";
  #   capabilities = "cap_sys_admin=eip";
  #   source = "${pkgs.sunshine}/bin/sunshine";
  # };

  # Sunshine user service (runs in graphical session)
  # systemd.user.services.sunshine = {
  #   description = "Self-hosted game stream host for Moonlight";
  #   wantedBy = ["graphical-session.target"];
  #   partOf = ["graphical-session.target"];
  #   after = ["graphical-session.target"];
  #   serviceConfig = {
  #     ExecStart = "/run/wrappers/bin/sunshine";
  #     Restart = "on-failure";
  #     RestartSec = "5s";
  #   };
  # };

  systemd.services.sunshine = {
    description = "Self-hosted game stream host for Moonlight";
    wantedBy = ["multi-user.target"];
    after = ["network.target"];

    serviceConfig = {
      ExecStart = "${pkgs.sunshine}/bin/sunshine";
      Restart = "on-failure";
      RestartSec = "5s";
      User = "root"; # Run as root
      # Set environment to access your display
      Environment = [
        "DISPLAY=:0"
        "XAUTHORITY=/home/YOUR_USERNAME/.Xauthority"
      ];
    };
  };

  # Required packages for services
  environment.systemPackages = with pkgs; [
    cloudflared
    input-remapper
  ];
  systemd.user.services.input-remapper = {
    enable = true;
    description = "Input Remapper";
  };
}
