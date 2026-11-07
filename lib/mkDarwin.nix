{ inputs, ... }:
{
  mkDarwin =
    {
      username,
      system ? "aarch64-darwin",
    }:
    inputs.nix-darwin.lib.darwinSystem {
      modules = [ ../hosts/${username} ];
      specialArgs = {
        inherit inputs username system;
      };
    };
}
