{ inputs, ... }:
(import ./mkHost.nix { inherit inputs; })
// (import ./mkHome.nix { inherit inputs; })
// (import ./mkDarwin.nix { inherit inputs; })
