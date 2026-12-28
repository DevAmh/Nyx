{
  nyx."security".doas.nyxos = {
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
