{lib, ...}:
{
  nyx."boot".s6.nyxos = {
    system.serviceManager = "s6";
    system.s6 = {
      logToConsole = true;
      # Do not require sshd to start at boot.
      rc.services.sshd.ofBundle = lib.mkForce [ ];
    };
  };
}
