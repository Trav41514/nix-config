{ pkgs, ... }:
{
  system.stateVersion = "26.05";

  nixpkgs.hostPlatform = "x86_64-linux";
  boot.kernelPackages = pkgs.linuxPackages_latest;

  hardware.enableRedistributableFirmware = true;
  hardware.cpu.amd.updateMicrocode = true;

  boot.initrd.availableKernelModules = [
    "ata_piix"
    "ohci_pci"
    "ehci_pci"
    "ahci"
    "sd_mod"
    "sr_mod"
  ];
  boot.initrd.kernelModules = [];
  boot.kernelModules = [];
  boot.kernelParams = ["amd_pstate=active"];
  boot.extraModulePackages = [];

  networking.hostName = "workstation";

  # Filesystem mounts
  fileSystems."/" = {
    device = "/dev/disk/by-uuid/d9108108-d6ea-4432-b9d6-dde83677be0e";
    fsType = "ext4";
  };
  fileSystems."/boot" = {
    device = "/dev/disk/by-uuid/EAA0-08F1";
    fsType = "vfat";
    options = ["fmask=0022" "dmask=0022"];
  };
  swapDevices = [{
    device = "/var/lib/swapfile";
    size = 16 * 1024;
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
    # Hardware
    ../../system/hardware_amdgpu.nix
    ../../system/hardware_razer.nix
    # System software and settings
    ../../system/common.nix
    ../../system/desktop_plasma6.nix
    # System services
    ../../services/ssh-server.nix
    ../../services/immich.nix
  ];
}