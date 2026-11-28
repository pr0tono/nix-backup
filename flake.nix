{
  description = "protono's flake";
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    millennium = {
      url = "github:SteamClientHomebrew/Millennium?dir=packages/nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nixcord = {
      url = "github:4evy/nixcord";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    spicetify-nix = {
      url = "github:Gerg-L/spicetify-nix"; 
      inputs.nixpkgs.follows = "nixpkgs";
    };  
    catppuccin-nix = {
      url = "github:catppuccin/nix/aa70e775fdb4e998314dd64fb4cf66aeaa87f6dd";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = {
    self,
    nixpkgs,
    home-manager,
    millennium,
    nixcord,
    spicetify-nix,
    catppuccin-nix,
    ...
  } @ inputs: {
    nixosConfigurations.vivobook-16 = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      specialArgs = {
        inherit 
          inputs
          millennium 
          nixcord 
          spicetify-nix 
          catppuccin-nix;
        };

      modules = [
        ./hosts/vivobook-16/configuration.nix
        home-manager.nixosModules.home-manager
        {
          home-manager.useGlobalPkgs = true;
          home-manager.useUserPackages = true;
          home-manager.backupFileExtension = "backup";
          home-manager.extraSpecialArgs = { inherit inputs nixcord millennium spicetify-nix catppuccin-nix; };
          home-manager.users.protono = ./hosts/vivobook-16/home.nix;
        }
      ];
    };
  };
}
