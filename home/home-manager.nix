{
  username,
  isDarwin,
  inputs,
  ...
}:
let
  inherit (inputs.nixpkgs) lib;
in
{
  imports = [
    ./cli.nix
    ./gui.nix
    ./zen-browser.nix
    inputs.nix-index-database.homeModules.nix-index
  ]
  ++ (
    if isDarwin then
      [
        ./systemd/commit-zt.nix
        ./services/syncthing.nix
        ./services/mpd.nix
      ]
    else
      [
        ./systemd
        ./services
      ]
  );

  nixpkgs.config.allowUnfree = true;
  targets.genericLinux.enable = !isDarwin;
  xdg.enable = !isDarwin;
  home.enableNixpkgsReleaseCheck = false;

  programs.nix-index-database.comma.enable = true;

  home = {
    homeDirectory = lib.mkForce (if isDarwin then "/Users/${username}" else "/home/${username}");
    inherit username;
    stateVersion = "23.11";
  };
}
