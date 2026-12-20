{ inputs, ... }:
let
  hmModule = import ./hmModule.nix { inherit inputs; };
in
{
  mkHost =
    {
      username,
      system ? "x86_64-linux",
      unstablePkgs ? import inputs.unstable {
        system = system;
        config.allowUnfree = true;
      },
      homeMods ? [ ],
    }:
    inputs.nixpkgs.lib.nixosSystem {
      specialArgs = {
        inherit
          inputs
          system
          username
          unstablePkgs
          ;
      };
      modules = [
        ../hosts/${username}
        ../modules/programs
        ../modules/services
        ../modules/desktop
        ../modules/hardware
        inputs.home-manager.nixosModules.home-manager
        (hmModule {
          inherit username system homeMods;
          isDarwin = false;
        })
        { system.stateVersion = "23.05"; }
      ];
    };
}
