{lib, inputs, ...}:
{
  den.hosts = {
    "x86_64-linux".rose.users.devamh = {};
  };

  den.aspects.rose = {
    includes = [<nyx/test>];
    nyxos = {pkgs, ...}: {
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
