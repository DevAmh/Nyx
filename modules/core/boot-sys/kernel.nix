{
  nyx."boot".kernel.nyxos = {pkgs, ...}: {
    boot.kernelPackages = pkgs.linuxPackages_6_12;









    boot.initrd.availableKernelModules = [
      "ahci"
      "nvme"
      "sdhci_pci"
      "sd_mod"
      "uas"
      "usb_storage"
      "virtio_blk"
      "virtio_pci"
      "virtio_scsi"
    ];
  };
}
