{ inputs }:
{
  username,
  system,
  isDarwin,
  homeMods ? [ ],
}:
{
  home-manager = {
    useGlobalPkgs = false;
    useUserPackages = true;
    backupFileExtension = "bak";
    extraSpecialArgs = { inherit inputs username system; };
    users.${username} = {
      imports = [
        (import ../home/home-manager.nix { inherit username inputs isDarwin; })
      ]
      ++ homeMods;
    };
  };
}
