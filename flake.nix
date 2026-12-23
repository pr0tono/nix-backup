{
  description = "protono's flake";
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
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
      url = "github:catppuccin/nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    oneclient = {
      url = "github:ZaferOrucoglu/oneclient-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = {
    self,
    nixpkgs,
    home-manager,
    nixcord,
    spicetify-nix,
    catppuccin-nix,
    oneclient,
    ...
  } @ inputs: {
    nixosConfigurations.vivobook-16 = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      specialArgs = {
        inherit 
          inputs
          nixcord 
          spicetify-nix 
          catppuccin-nix
          oneclient;
        };

      modules = [
        ./hosts/vivobook-16/configuration.nix
        home-manager.nixosModules.home-manager
        {
          home-manager.useGlobalPkgs = true;
          home-manager.useUserPackages = true;
          home-manager.backupFileExtension = "backup";
          home-manager.extraSpecialArgs = { inherit inputs nixcord spicetify-nix catppuccin-nix oneclient; };
          home-manager.users.protono = ./hosts/vivobook-16/home.nix;
        }
      ];
    };
  };
}
