{ pkgs, ... }:
{
  hardware.amdgpu.overdrive.enable = true;

  # GPU monitor
  services.lact.enable = true;

  # Hardware accelerated video decode
  hardware.graphics = {
    extraPackages = with pkgs; [
      libva
      libva-vdpau-driver
      libvdpau-va-gl
    ];
    extraPackages32 = with pkgs.pkgsi686Linux; [
      libva-vdpau-driver
      libvdpau-va-gl
    ];
  };
}