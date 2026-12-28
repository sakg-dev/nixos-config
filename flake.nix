{
    description = "NixOS system config by sakg-dev";

    inputs = {
        nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
        agenix.url = "github:ryantm/agenix";
        disko.url = "github:nix-community/disko";
        disko.inputs.nixpkgs.follows = "nixpkgs";
    };

    outputs = { nixpkgs, ...  }@inputs: let
        mkSystem = import ./lib/mksystem.nix {
            inherit nixpkgs inputs;
        };
    in {
        nixosConfigurations.vps = mkSystem "vps" {
            system = "x86_64-linux";
            user   = "sakg";
        };
    };
}

