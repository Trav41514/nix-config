{ pkgs, lib, ... }:
{
  system.stateVersion = "26.05";

  nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
  boot.kernelPackages = pkgs.linuxPackages_latest;

  hardware.enableRedistributableFirmware = true;
  hardware.cpu.intel.updateMicrocode = true;

  boot.initrd.availableKernelModules = [
    "xhci_pci"
    "ehci_pci"
    "ahci"
    "usb_storage"
    "sd_mod"
    "sr_mod"
    "rtsx_pci_sdmmc"
  ];
  boot.initrd.kernelModules = [];
  boot.kernelModules = ["kvm-intel"];
  boot.extraModulePackages = [];

  networking.hostName = "laptop";

  fileSystems."/" = {
    device = "/dev/disk/by-uuid/53a87c24-8f14-453c-81a4-225e1f9fe4c9";
    fsType = "ext4";
  };
  fileSystems."/boot" = {
    device = "/dev/disk/by-uuid/A38A-7978";
    fsType = "vfat";
    options = ["fmask=0077" "dmask=0077"];
  };
  swapDevices = [{
    device = "/dev/disk/by-uuid/587896cd-1d64-4cff-a8a0-3931d45b6352";
  }];

  # TODO: Required by Sublime Text. This "has" to happen at the system level. Remove as soon as possible
  nixpkgs.config.permittedInsecurePackages = [
    "openssl-1.1.1w"
  ];

  imports = [
    # Common shared systems
    ../../system/core_nix.nix
    ../../system/core_boot_efi.nix
    ../../system/core_audio.nix
    ../../system/core_networking.nix
    # System software and settings
    ../../system/common.nix
    ../../system/desktop_plasma6.nix
  ];
}