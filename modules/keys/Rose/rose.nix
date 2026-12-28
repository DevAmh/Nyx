{lib, ...}:
{
  den.hosts = {
    "x86_64-linux".rose.users.devamh = {};
  };

  den.aspects.rose = {
    includes = [<nyx/test>];
    nyxos = {pkgs, ...}: {
      disko.imageBuilder.qemu = lib.mkForce null;
      imports = [./_disko.nix];
      users.users.devamh = {
        initialPassword = "nixos sucks";
        shell = pkgs.alt.slam.fish;
      };
    };
  };
}
