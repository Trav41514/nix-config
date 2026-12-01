{ config, ... }:
{
  networking.networkmanager.enable = true;

  # My systems will never use a mobile broadband adaptor
  networking.modemmanager.enable = false;

  networking.nftables.enable = true;

  networking.firewall.enable = true;
  networking.firewall.backend = "nftables";
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];

  # Enable the mDNS and Zeroconf domains by default.
  services.avahi.enable = true;

  # All of my systems should be on the tailscale network.
  # It will require a "tailscale login" to authenticate before it will be active
  services.tailscale = {
    enable = true;
    openFirewall = true;
    useRoutingFeatures = "both";
  };
}