{
  nyx."system".nix.nyxos = {
    services.nix-daemon = {
      enable = true;
      settings = {
        substituters = [
          "https://narcache.informatics.coop"
          "https://cache.tvl.su"
              "https://nix-community.cachix.org"

              "https://cache.nixos.org/"
        ];
        trusted-public-keys = [
          "narcache.informatics.coop:S7aqboQhIrofJ6Oxc2mqy8rLnrnHOz8nBapwScBzbsE="
          "cache.tvl.su:kjc6KOMupXc1vHVufJUoDUYeLzbwSr9abcAKdn/U1Jk="
          "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
          "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
        ];
        extra-substituters = [
          # https://cache.nixos.org
        ];
        extra-trusted-public-keys = [
          # Not recommended but it can speed things up.
          # "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
        ];
      };
    };
  };
}
