{
  nyx."test".includes = [
    <nyx/boot/firmware>
    <nyx/boot/kernel>
    <nyx/boot/s6>

    # networking
    <nyx/networking/dhcpcd>

    # security
    <nyx/security/doas>

    # system
    <nyx/system/environment>
    <nyx/system/nix>
    <nyx/system/packages>
  ];
}
