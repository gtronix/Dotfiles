### CONTAINER ###
{ config, pkgs, ... }:

{
  #Docker
  virtualisation.docker.enable = true;

  # Virt-Manager
  virtualisation.libvirtd.enable = true;
  programs.virt-manager.enable = true;

  #Incus
  virtualisation.incus.enable = true;
  virtualisation.incus.ui.enable = true;
  networking.nftables.enable = true;
  nixpkgs.config.allowBroken = true;
  networking.firewall.trustedInterfaces = [ "incusbr0" ];

 ##NFS
 # services.nfs.server.enable = true;
 # services.nfs.server.exports = ''
 #   /home/media/nfs 192.168.1.0/255.255.255.0(rw,no_subtree_check)
 # '';
}
