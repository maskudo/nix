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
      ...
    }:
    inputs.home-manager.lib.homeManagerConfiguration {
      modules = [
        (import ../home/home-manager.nix {
          homeDirectory = if isDarwin then "/Users/${username}" else "/home/${username}";
          inherit
            username
            inputs
            isDarwin
            ;
        })
        inputs.nix-index-database.homeModules.nix-index
        (
          { ... }:
          {
            programs.nix-index-database.comma.enable = true;
          }
        )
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
