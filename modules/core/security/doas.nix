{
  nyx."security".doas.nyxos = {
    services.getty.enable = true;
    doas = {
      enable = true;
      rules = [
        {
          identity = "guest";
          options = [
            "nopass"
          ];
        }
      ];
    };
  };
}
