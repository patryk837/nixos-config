{
  description = "neria's NixOS configuration";

  inputs = {
    # pinned to the installed release
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

    helium.url = "github:schembriaiden/helium-browser-nix-flake";
    helium.inputs.nixpkgs.follows = "nixpkgs";

    home-manager.url = "github:nix-community/home-manager/release-26.11";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";

    # "cachix" branch tracks the project's binary cache;
    # do NOT add nixpkgs.follows here or the cache is missed
    luciole.url = "github:noctalia-dev/luciole/cachix";
  };

  outputs = { nixpkgs, ... }@inputs: {
    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
      specialArgs = { inherit inputs; };
      modules = [ ./configuration.nix ];
    };
  };
}
