{ inputs, ... }:
{
  flake = {
    nixosConfigurations = {

      workstation = inputs.nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          # AMD Ryzen 5900X
          inputs.nixos-hardware.nixosModules.common-cpu-amd-zenpower
          # AMD Radeon RX 9070 XT
          inputs.nixos-hardware.nixosModules.common-gpu-amd
          # NVMe
          inputs.nixos-hardware.nixosModules.common-pc-ssd
          # Elgato 4K60 Pro MK.2
          inputs.sc0710.nixosModules.default

          # Home Manager
          inputs.home-manager.nixosModules.home-manager {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.extraSpecialArgs = { inherit inputs; };
            home-manager.users.dawn = import ../home/dawn;
          }

          ./workstation.nix

          ../users/dawn.nix
        ];
        specialArgs = { inherit inputs; };
      };

      laptop = inputs.nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          # Intel Core i5-3317U
          # Nvidia Geforce GT 620M
          
          # Home Manager
          inputs.home-manager.nixosModules.home-manager {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.extraSpecialArgs = { inherit inputs; };
            home-manager.users.dawn = import ../home/dawn;
          }

          ./laptop.nix

          ../users/dawn.nix
        ];
        specialArgs = { inherit inputs; };
      };
      
    };
  };
}