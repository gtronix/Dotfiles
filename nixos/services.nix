### SERVICES ###
{ config, lib, pkgs, ... }:

{
  # Enable Syncthing
  services.syncthing = {
    enable = true;
    dataDir = "$HOME";
    openDefaultPorts = true;
    configDir = "$HOME/.config/syncthing";
    user = "$USER";
    group = "users";
    guiAddress = "192.168.1.102:8384";
  };
}
