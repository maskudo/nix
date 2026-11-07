dir:
let
  entries = builtins.readDir dir;
  isNixModule =
    name:
    entries.${name} == "regular"
    && name != "default.nix"
    && builtins.match ".+\\.nix" name != null;
  names = builtins.filter isNixModule (builtins.attrNames entries);
in
map (name: dir + "/${name}") names
