{
  description = "NixOS Nxus Dev <3";
  inputs = {
    nixpkgs.url = "nixpkgs/nixos-25.11";
    nixpkgs-unstable.url = "nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager/release-25.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };
  outputs =
    inputs@{
      self,
      nixpkgs,
      home-manager,
      nixpkgs-unstable,
      ...
    }:
    {
      nixosConfigurations.nxvoid = nixpkgs.lib.nixosSystem {
        specialArgs =
          let
            system = "x86_64-linux";
          in
          {
            pkgs-unstable = import nixpkgs-unstable {
              inherit system;
              config.allowUnfree = false;
            };
          };
        modules = [
          ./configuration.nix
          home-manager.nixosModules.home-manager
          {
            home-manager = {
              useGlobalPkgs = true;
              useUserPackages = true;
              users.nxus = import ./home.nix;
              backupFileExtension = "backup";
            };
          }
        ];
      };
    };

}
