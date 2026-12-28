{ nixpkgs, inputs }:

name:
{
    system,
    user
}:

let
    # hardcoded for now as there is no other system
    isVM = true;

    machineConfig = ../machines/${name}.nix;

    systemFunc = nixpkgs.lib.nixosSystem;

    inherit (nixpkgs.lib) optionals;
in systemFunc rec {
    inherit system;

    modules = [
        { nixpkgs.config.allowUnfree = true; }
    ] ++ optionals isVM [
        inputs.agenix.nixosModules.default
        inputs.disko.nixosModules.disko
    ] ++ [
        machineConfig
        {
            config._module.args = {
                currentSystem = system;
                currentSystemName = name;
                currentSystemUser = user;
                inputs = inputs;
            };
        }
    ];
}
