{
  description = "danish's NixOS flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Deliberately NOT following nixpkgs: needed for the binary cache to hit.
    vicinae.url = "github:vicinaehq/vicinae";
  };

  outputs = { self, nixpkgs, home-manager, vicinae, ... }:
    let
      mkHost = hostPath: nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          (hostPath + "/default.nix")
          ./configuration.nix

          home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.backupFileExtension = "hm-backup";

            # Vicinae ships its own HM module; this replaces HM's built-in one.
            home-manager.sharedModules = [ vicinae.homeManagerModules.default ];

            home-manager.users.danish = import ./home.nix;
          }
        ];
      };
    in
    {
      nixosConfigurations = {
        t450 = mkHost ./hosts/t450;
      };
    };
}
