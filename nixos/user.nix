{ config, pkgs, ... }:

{
  # Enable automatic login for the user.
  services.displayManager.autoLogin.enable = true;
  services.displayManager.autoLogin.user = "gtronix";
  services.displayManager.defaultSession = "cinnamon";

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.gtronix = {
    isNormalUser = true;
    description = "Gtronix";
    extraGroups = [ "networkmanager" "wheel" "docker" "jackaudio" "incus-admin" ];
    packages = with pkgs; [
     #Image
     gimp
     # Music
     #vcv-rack
     reaper
     hydrogen
     odin2
     surge
     surge-XT
     bristol
     drumkv1
     cmatrix
     tuxguitar
     guitarix
     lingot
     tonelib-jam
     sound-juicer
     # Video
     vlc
     qbittorrent
     freetube
     yt-dlp
     ffmpeg
     intel-media-driver
     libva-utils
     kdePackages.kdenlive
     # Games
     luanti
     zeroad
     openttd
     retroarch-full
     # Internet
     librewolf
     #Office
     onlyoffice-desktopeditors
     logseq
     # Programming
     ghostty
     vscodium
     git
     uv
     sqlite
     python314
     opentofu
     ansible
     rustdesk
   ];
  };

  # Gaming
  programs.steam.enable = true;
  hardware.steam-hardware.enable = true;
  programs.steam.protontricks.enable = true;

}
