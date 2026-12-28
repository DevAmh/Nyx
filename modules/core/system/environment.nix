{
  nyx."system".environment.nyxos = {
    environment.etc = {


      "fish/conf.d/slam-hints.fish".text = ''
        # Preload some hints into the history.
        history append \
            'nix-env -i -A pkgs.hello' \
            'npins add forgejo git.informatics.coop nix slam -b trunk' \
            's6-logwatch /var/log/dmesg | s6-tai64ndiff' \
            's6-logwatch /var/log/syslog | s6-tai64ndiff' \
            's6-logwatch /var/log/system-bus | s6-tai64ndiff' \
            's6 live status' \
            's6 live restart dhcpcd' \
            'wpa_cli add_network' \
            'wpa_cli scan' \
            'wpa_cli results' \
            'wpa_cli 0 ssid ""' \
            'wpa_cli 0 psk ""'

      '';


      issue.text = ''
        +------------------------------------------------------------------+
        |  NOTICE: AUTHORIZED USE ONLY                                     |
        |  Unauthorized access is strictly prohibited. All activity on     |
        |  this system may be monitored, recorded, and audited.            |
        +------------------------------------------------------------------+
      '';

      motd.text = ''
        Use 'doas' to get root.
        Start sshd with "doas s6 live start sshd".what
        A sample system configuration is at "/etc/slam".
        Good luck.
      '';
    };
  };
}
