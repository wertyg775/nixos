{
  description = "danish's NixOS flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";    
    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    llm-agents.url = "github:numtide/llm-agents.nix";

    # Deliberately NOT following nixpkgs: needed for the binary cache to hit.
    vicinae.url = "github:vicinaehq/vicinae";

    stylix = {
      url = "github:nix-community/stylix/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, home-manager, vicinae, stylix, ... }@inputs:
    let
      mkHost = hostPath: nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = { inherit inputs; };
        modules = [
          (hostPath + "/default.nix")
          ./configuration.nix
          stylix.nixosModules.stylix

          home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.backupFileExtension = "hm-backup";
            home-manager.extraSpecialArgs = { inherit inputs; };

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
