{ inputs, ... }:
{
  flake.loadedRose = true;
  den.hosts = {
    "x86_64-linux".rose = {
      class = "nyxos";
      users.devamh = {};
    };
  };

  den.aspects.rose = {
    includes = [<nyx/test>];
    nyxos = {pkgs, ...}: {
      imports = [./_disko.nix];
      users.users.devamh = {
        initialPassword = "nixos sucks";
        shell = pkgs.alt.slam.fish;
      };
    };
  };
}
