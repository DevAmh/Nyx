{
  nyx."system".packages.nyxos = {pkgs, ...}: {
    environment.systemPackages = builtins.attrValues {
      inherit (pkgs)
        gitMinimal
        nano
        pciutils
        pmutils
        screen
        tmux
        sbctl
        limine
      ;
    };
  };
}
