{ config, pkgs, ... }:

{
  environment.systemPackages = [
    pkgs.cifs-utils
  ];

  fileSystems."/media/fileshare" = {
    device = "//192.168.0.113/files";
    fsType = "cifs";

    options = [
      "credentials=/etc/smb-credentials/fileshare"
      "vers=3.0"
      "noperm"
      "_netdev"
      "noauto"
      "x-systemd.automount"
      "x-systemd.idle-timeout=60"
      "x-systemd.device-timeout=5s"
      "x-systemd.mount-timeout=5s"
    ];
  };
}
