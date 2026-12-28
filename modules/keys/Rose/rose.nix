{lib, inputs, ...}:
{
  den.hosts = {
    "x86_64-linux".rose.users.devamh = {};
  };

  den.aspects.rose = {
    includes = [<nyx/test>];
    nyxos = {pkgs, ...}: {
      boot.initrd.supportedFilesystems.btrfs.enable = true;

      fileSystems."/".device = lib.mkForce "/dev/nvme0n1p2";
      imports = [./_disko.nix
          inputs.disko.nixosModules.disko
      ];
      users.users.devamh = {
        initialPassword = "nixos sucks";
        shell = pkgs.alt.slam.fish;
      };
    };
  };
}
