{
  description = "icubevk's Standalone Home Manager Flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    serpantinum.url = "github:ilyamiro/serpantinum";
  };

  outputs = { 
    nixpkgs, 
    home-manager,
    serpantinum,
    ... }: 
  let 
    username = "icubevk";
    hostname = "citadel";
  in {
    homeConfigurations.${username} = home-manager.lib.homeManagerConfiguration {
      pkgs = import nixpkgs {
        system = "x86_64-linux";
        config.allowUnfree = true;
      };
      extraSpecialArgs = { 
        inherit serpantinum;
        user = username;
        host = hostname;
      };
      modules = [
        ./home.nix
      ];
    };
  };
}