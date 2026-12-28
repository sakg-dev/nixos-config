{ nixpkgs, inputs }:

name:
{
    system,
    user
}:

let
    # hardcoded for now as there is no other system
    isVPS = true;

    vpsConfig = ../hosts/vps;

    systemFunc = nixpkgs.lib.nixosSystem;

    inherit (nixpkgs.lib) optionals;
in systemFunc rec {
    inherit system;

    modules = [
        { nixpkgs.config.allowUnfree = true; }
    ] ++ optionals isVPS [
        vpsConfig
        inputs.agenix.nixosModules.default
        inputs.disko.nixosModules.disko
    ] ++ [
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
