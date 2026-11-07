{ inputs, ... }:
{
  imports = [ inputs.flake-programs-sqlite.nixosModules.programs-sqlite ];
}
