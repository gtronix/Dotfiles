### NETWORK ###
{ config, pkgs, ... }:

{
  networking.hostName = "nixos"; # Define your hostname.
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Enable networking
  networking.networkmanager.enable = true;

  # Enable the OpenSSH daemon.
  services.openssh.enable = true;

  # Open ports in the firewall.
  networking.firewall.allowedTCPPorts = [ 22 ];
  networking.firewall.allowedUDPPorts = [ 22 ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  # DNS
  networking.nameservers = [ "1.1.1.1" "1.0.0.1" ];

  # Wireguard
  networking.wireguard.enable = true;
  networking.wg-quick.interfaces.wg0.configFile = "$HOME/.secret/wg0.conf";

  # Static ip
  networking = {
    interfaces.enp3s0f0 = {
      ipv4.addresses = [{
        address = "192.168.1.102";
        prefixLength = 24;
      }];
    };
    defaultGateway = {
      address = "192.168.1.1";
      interface = "enp3s0f0";
    };
  };

}
