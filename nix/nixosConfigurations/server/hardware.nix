{ lib, ... }:

{
  hardware.enableRedistributableFirmware = true;
  hardware.cpu.amd.updateMicrocode = true;

  boot = {
    kernelModules = [
      "kvm-amd"
      "ipmi_si"
      "ipmi_devintf"
      "ast"
    ];
    initrd.availableKernelModules = [
      "ahci"
      "igb"
      "nvme"
      "sd_mod"
      "xhci_pci"
      "usbhid"
    ];
    initrd.kernelModules = [ ];
    extraModulePackages = [ ];
  };

  fileSystems."/" = {
    device = "/dev/disk/by-uuid/b6084276-3ff1-4b06-ba15-169924a4b92d";
    fsType = "ext4";
  };

  fileSystems."/boot" = {
    device = "/dev/disk/by-uuid/D050-90B0";
    fsType = "vfat";
    options = [
      "fmask=0077"
      "dmask=0077"
    ];
  };

  swapDevices = [ ];

  nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
}
