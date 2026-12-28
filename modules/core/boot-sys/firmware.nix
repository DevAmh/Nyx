{
  nyx."boot".firmware.nyxos = {pkgs, ...}: {
    hardware = {
      firmware = [ pkgs.linux-firmware ];
      firmwareGlobs = [
        # Include about 100MiB of Intel blobs into the image.
        "iwlwifi-*"
      ];
    };
  };
}
