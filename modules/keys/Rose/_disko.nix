{ inputs, lib, ... }:
let
  devices = import ./_devices.nix;

  fileSystems = (inputs.disko.lib.config { disko.devices = devices; }).fileSystems;
in
{
  fileSystems = lib.mkMerge [
    fileSystems
    {
      "/persist".neededForBoot = true;
      "/nix".neededForBoot = true;
      "/tmp" = {
        device = "tmpfs";
        fsType = "tmpfs";
        options = [
          "nosuid"
          "nodev"
          "mode=1777"
        ];
      };

      /*
      "/boot" = {
        device = lib.mkForce "/dev/nvme0n1p1";
        noCheck = true;
        options = [ "X-mount.mkdir" ];
      };
      */

      "/".device = lib.mkForce "/dev/disk/by-uuid/0cb0dcb7-4800-4183-9d53-e5e0bfc80792";
      "/boot".device = lib.mkForce "/dev/disk/by-uuid/FA62-B453";
    }
  ];

  boot.initrd.supportedFilesystems.btrfs.enable = true;
}
