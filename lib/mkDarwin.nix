{ inputs, ... }:
let
  hmModule = import ./hmModule.nix { inherit inputs; };
in
{
  mkDarwin =
    {
      username,
      system ? "aarch64-darwin",
      homeMods ? [ ],
    }:
    inputs.nix-darwin.lib.darwinSystem {
      specialArgs = {
        inherit inputs username system;
      };
      modules = [
        ../hosts/${username}
        inputs.home-manager.darwinModules.home-manager
        (hmModule {
          inherit username system homeMods;
          isDarwin = true;
        })
      ];
    };
}
