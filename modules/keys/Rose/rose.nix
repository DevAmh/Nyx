{lib, inputs, ...}:
{
  den.hosts."x86_64-linux".rose = {
    class = "nyxos";
    #instantiate = inputs.nyxos.lib.nyxosSystem;   # your NyxOS builder's real name
    #intoAttr = [ "nixosConfigurations" "rose" ];
    users.devamh = {};
  };

  den.aspects.rose = {
    includes = [<nyx/test>];
    nyxos = {pkgs, ...}: {
      imports = [./_disko.nix];

      users.users.devamh = {
        initialPassword = "nixos sucks";
        shell = pkgs.alt.slam.fish;
        group = "users";
        extraGroups = [
          "wheel"
          "video"
          "wheel"
        ];
      };
    };
  };
}
