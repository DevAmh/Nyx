{
  inputs = {
    # nixpkgs repository containing packages and functions.
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    # NyxOS a custom build OS based on NixOS, Slam and Finix;
    nyxos.url = "git+https://tangled.org/devamh.tngl.sh/NyxOS";
    nyxos.inputs.nixpkgs.follows = "nixpkgs";

    # nyxstuff collection of custom assets, scripts and pkgs.
    nyxstuff.url = "git+https://tangled.org/devamh.tngl.sh/Nyxstuff";
    nyxstuff.inputs.nixpkgs.follows = "nixpkgs";

    # Distributed framework for writing Nix Flakes.
    flake-parts.url = "github:hercules-ci/flake-parts";

    # Aspect-oriented, context-driven Nix configurations.
    import-tree.url = "github:denful/import-tree";
    den.url = "github:denful/den";

    # disko declaritive disk partitioning
    disko.url = "github:nix-community/disko";
    disko.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs = inputs: with inputs;
  flake-parts.lib.mkFlake {inherit inputs;}
  (nyxstuff.lib.import-dir ./modules);
}
