### SYSTEMD ###
{ config, pkgs, ... }:

{
  # systemd.user.services.reboot-at-1am = {
  #   enable = true;
  #   description = "Reboot at 1am";
  #   serviceConfig = {
  #     Type = "oneshot";
  #     ExecStart = "/run/current-system/sw/bin/systemctl reboot";
  #   };
  # };

  # systemd.user.timers.reboot-at-1am = {
  #   enable = true;
  #   description = "Reboot at 1am timer";
  #   wantedBy = [ "timers.target" ];
  #   timerConfig = {
  #     OnCalendar = "*-*-* 1:15:00";
  #     Unit = "reboot-at-1am.service";
  #   };
  # };

}
