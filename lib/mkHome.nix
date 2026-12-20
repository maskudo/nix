{ inputs, ... }:
{
  mkHome =
    {
      username,
      system ? "x86_64-linux",
      unstablePkgs ? import inputs.unstable {
        system = system;
        config.allowUnfree = true;
      },
      mods ? [ ],
      isDarwin ? unstablePkgs.stdenv.hostPlatform.isDarwin,
    }:
    inputs.home-manager.lib.homeManagerConfiguration {
      modules = [
        (import ../home/home-manager.nix { inherit username inputs isDarwin; })
      ]
      ++ mods;
      pkgs = unstablePkgs;
      extraSpecialArgs = {
        inherit
          username
          inputs
          system
          ;
      };
    };
}
