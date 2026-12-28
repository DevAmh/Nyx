{lib, inputs, ...}:
{
  den.hosts = {
    "x86_64-linux".rose.users.devamh = {};
  };

  den.aspects.rose = {
    includes = [<nyx/test> <nyx/rose/disko>];
    nyxos = {pkgs, ...}: {
      users.users.devamh = {
        initialPassword = "nixos sucks";
        shell = pkgs.alt.slam.fish;
      };
    };
  };
}
