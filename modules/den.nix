{inputs, ...}:
{
  imports = [
    inputs.den.flakeModule
    (inputs.den.namespace "nyx" false)
    inputs.nyxstuff.den
  ];

  den.default.includes = [
    <den/primary-user>
  ];
}
