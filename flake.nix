{
  description = "NixOS Nxus Dev <3";
  inputs = {
    nixpkgs.url = "nixpkgs/nixos-26.05";
    nixpkgs-unstable.url = "nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    sops-nix = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    macht = {
      url = "github:fmtracker/macht";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };
  outputs =
    inputs@{
      self,
      nixpkgs,
      home-manager,
      nixpkgs-unstable,
      sops-nix,
      ...
    }:
    let
      system = "x86_64-linux";
      pkgs-unstable = import nixpkgs-unstable {
        inherit system;
        config.allowUnfree = true;
      };

    in

    {
      nixosConfigurations.nxvoid = nixpkgs.lib.nixosSystem {
        specialArgs = { inherit pkgs-unstable sops-nix; };
        modules = [
          ./configuration.nix
          home-manager.nixosModules.home-manager
          {
            home-manager = {
              useGlobalPkgs = true;
              useUserPackages = true;
              users.nxus = import ./home.nix;
              backupFileExtension = "backup";
              extraSpecialArgs = { inherit inputs pkgs-unstable sops-nix; };
            };
          }
        ];
      };
    };

}
