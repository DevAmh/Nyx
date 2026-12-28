{lib, ...}:
{
  disko.devices.disk."RoseOS" = {
    device = "/dev/nvme0n1";
    type = "disk";
    content.type = "gpt";

    # boot partition
    content.partitions.esp = {
      type = "EF00";
      size = "500M";
      content.type = "filesystem";
      content.format = "vfat";
      content.mountpoint = "/boot";
    };

    # system parition
    content.partitions.root = {
      size = "100%";
      content.type = "btrfs";
      content.extraArgs = [ "-f" ];
    };

    content.partitions.root.content.subvolumes = {
      # system / mount point
      "rootfs".mountpoint = "/";
      "rootfs".mountOptions = [
        "compress=zstd"
        "noatime"
      ];

      # my home directory
      "home".mountpoint = "/home";
      "home".mountOptions = [ "compress=zstd" ];

      # nix store
      "nix".mountpoint = "/nix";
      "nix".mountOptions = [
        "compress=zstd"
        "noatime"
      ];

      # presist if needed
      "persist".mountpoint = "/persist";
      "persist".mountOptions = [
        "compress=zstd"
        "noatime"
      ];
    };

    # swap partition // no need if ur using zram
    #content.partitions.swap = {
    #  size = "8G";
    #  content.type = "swap";
    #  content.resumeDevice = true;
    #};
  };

  boot.initrd.supportedFilesystems.btrfs.enable = true;

 # fileSystems."/".device = lib.mkForce "/dev/nvme0n1p2";
  #fileSystems."/home".device = lib.mkForce "/dev/nvme0n1p2";
  #fileSystems."/persist".device = lib.mkForce "/dev/nvme0n1p2";
  #fileSystems."/nix".device = lib.mkForce "/dev/nvme0n1p2";
  fileSystems."/nix".neededForBoot = true;
  fileSystems."/persist".neededForBoot = true;
  #fileSystems."/boot".device = lib.mkForce "/dev/nvme0n1p1";

  #disko.imageBuilder.qemu = lib.mkForce null; # fix it one day
  #
  fileSystems."/" = {
    device = "/dev/nvme0n1p2";
    fsType = "tmpfs";
  };
}
