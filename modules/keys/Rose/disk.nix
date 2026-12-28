{lib, self, ...}:
{
  nyx."rose".disko.nyxos = {pkgs, ...}:
  let
  devices.disk."RoseOS" = {
    device = "/dev/nvme0n1";
    type = "disk";
    content.type = "gpt";

    content.partitions.ESP = {
      type = "EF00";
      size = "1G";
      content.type = "filesystem";
      content.format = "vfat";
      content.mountpoint = "/boot";
      content.mountOptions = [ "umask=0077" ];
    };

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
  };

  devices.nodev = {
    "/var/tmp" = {
      fsType = "tmpfs";
      mountOptions = [
        "size=2G"
        "mode=1777"
        "noatime"
        "nodev"
        "nosuid"
      ];
    };
    "/tmp" = {
      fsType = "tmpfs";
      mountOptions = [
        "size=2G"
        "mode=1777"
        "noatime"
        "nodev"
        "nosuid"
      ];
    };
  };

  diskoConfig =
    (self.inputs.nixpkgs.lib.nixosSystem {
      system = pkgs.stdenv.hostPlatform.system;
      modules = [
        self.inputs.disko.nixosModules.disko
        { disko.devices = devices; }
      ];
    }).config.disko.devices._config;
in
{  # Disko Disk management on other systems
  # brtrfs currenty, looking into luks.
  fileSystems = diskoConfig.fileSystems;
  boot.initrd.supportedFilesystems.btrfs.enable = true;
};
}
