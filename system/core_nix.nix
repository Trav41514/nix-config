{ ... }:
{
  nixpkgs.config.allowUnfree = true;

  nix.settings.experimental-features = ["nix-command" "flakes"];

  # Packages which are core to a NixOS system, no matter which
  environment.systemPackages = with pkgs; [
    git
    nh
    nixd
    wget
    neovim
    htop
  ];
}