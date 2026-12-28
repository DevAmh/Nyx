{
  nyx."networking".dhcpcd.nyxos = {
    services.dhcpcd.enable = true;
    services.openssh.enable = true; # for now
  };
}
