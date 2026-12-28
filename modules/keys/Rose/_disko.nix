{ inputs, lib, ... }:
let
  devices = import ./_devices.nix;
  diskoFs = (inputs.disko.lib.config { disko.devices = devices; }).fileSystems;
  root = lib.mkForce "/dev/nvme0n1p2";
in
{
  fileSystems = lib.mkMerge [
    diskoFs
    {
      "/".device = root;
      "/home".device = root;
      "/nix".device = root;
      "/persist".device = root;
      "/boot".device = lib.mkForce "/dev/nvme0n1p1";

      "/nix".neededForBoot = true;
      "/persist".neededForBoot = true;

      "/tmp" = {
        device = "tmpfs";
        fsType = "tmpfs";
        options = [ "nosuid" "nodev" "mode=1777" ];
      };
    }
  ];

  boot.initrd.supportedFilesystems.btrfs.enable = true;
}
