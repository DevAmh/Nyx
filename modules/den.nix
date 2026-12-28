{inputs, ...}:
{
  imports = [
    (inputs.den.namespace "nyx" false)
    inputs.den.flakeModule
    #inputs.disko.nixosModules.disko
  ];

  den.default.includes = [
    <den/primary-user>
  ];

  den.default.os.imports = [
    inputs.nyxstuff.den
  ];
}
