{inputs, ...}:
{
  imports = [
    (inputs.den.namespace "nyx" false)
    inputs.den.flakeModule
    inputs.nyxstuff.den
  ];

  den.default.includes = [
    <den/primary-user>
  ];
}
