### ADMIN ###
{ config, pkgs, ... }:

{
  # Auto Upgrade
  system.autoUpgrade.enable = true;
  system.autoUpgrade.allowReboot = true;

  # Set your time zone.
  time.timeZone = "America/Toronto";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_CA.UTF-8";

  # Configure keymap in X11
  services.xserver = {
    xkb.layout = "us,ca";
    xkb.variant = "";
  };

  # Enable CUPS to print documents.
  services.printing.enable = true;

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [
    vim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
    wget
    curl
    fastfetch
    vsftpd
    libvirt
    btop
    #Hyprland
    font-awesome
    rofi
    hyprpaper
    networkmanagerapplet
    #music
    libjack2
    jack2
    qjackctl
  ];

  nixpkgs.config.permittedInsecurePackages = [
              ];

}
