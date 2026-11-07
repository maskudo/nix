{ inputs, ... }:
{
  mkHost =
    {
      username,
      system ? "x86_64-linux",
      unstablePkgs ? import inputs.unstable {
        system = system;
        config.allowUnfree = true;
      },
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
        { system.stateVersion = "23.05"; }
      ];
    };
}
