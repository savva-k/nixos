{ ... }:

{
  systemd.tmpfiles.rules = [
    # Make sure /srv/workspace exists and all new files get "developers" group access
    "d /srv/workspace 2775 user developers -"
    # Make sure new files are fully available to the group (by default umask 022 only allows reading)
    "a+ /srv/workspace - - - - d:g::rwx"
  ];
}
