{inputs, ...}:
{
  imports = [
    (inputs.den.namespace "nyx" false)
    inputs.den.flakeModule
    inputs.nyxstuff.den
    #inputs.disko.nixosModules.disko

  ];

  den.default.includes = [
    <den/primary-user>
  ];
}
