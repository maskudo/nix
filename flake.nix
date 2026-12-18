{
  description = "mk489's nix config'";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
    unstable.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    home-manager.inputs.nixpkgs.follows = "unstable";
    home-manager.url = "github:nix-community/home-manager";
    proxmox-nixos.url = "github:SaumonNet/proxmox-nixos";
    grub2-themes.url = "github:vinceliuice/grub2-themes";
    zen-browser.url = "github:0xc000022070/zen-browser-flake";
    portainer-on-nixos.url = "gitlab:cbleslie/portainer-on-nixos";
    portainer-on-nixos.inputs.nixpkgs.follows = "nixpkgs";
    flake-programs-sqlite.url = "github:wamserma/flake-programs-sqlite";
    flake-programs-sqlite.inputs.nixpkgs.follows = "unstable";
    nix-index-database.url = "github:nix-community/nix-index-database";
    nix-index-database.inputs.nixpkgs.follows = "unstable";
    mango = {
      url = "github:mangowm/mango";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nix-darwin.url = "github:nix-darwin/nix-darwin/master";
    nix-darwin.inputs.nixpkgs.follows = "unstable";
  };

  outputs =
    inputs:
    let
      mk489 = "mk489";
      omen = "omen";
      optiplex = "optiplex";
      libx = import ./lib {
        inherit
          inputs
          ;
      };
    in
    {
      # NixOS configuration entrypoint
      # Available through 'nixos-rebuild --flake .#your-hostname'
      # sudo nixos-rebuild switch --flake .#mk489
      nixosConfigurations = {
        mk489 = libx.mkHost {
          username = mk489;
        };
        omen = libx.mkHost {
          username = omen;
        };
        optiplex = libx.mkHost {
          username = optiplex;
        };
      };

      # Standalone home-manager configuration entrypoint
      # Available through 'home-manager --flake .#your-username@your-hostname'
      # home-manager -- build --flake .mk489
      # home-manager -- switch --flake .mk489

      homeConfigurations = {
        mk489 = libx.mkHome {
          system = "x86_64-linux";
          username = mk489;
          mods = [
            (
              { ... }:
              {
                services.sync-photos.enable = true;
              }
            )
          ];
        };
        optiplex = libx.mkHome {
          system = "x86_64-linux";
          username = optiplex;
          mods = [
            (
              { ... }:
              {
                services.sync-photos.enable = true;
                my.gui.enable = false;
              }
            )
          ];
        };
        omen = libx.mkHome {
          system = "x86_64-linux";
          username = omen;
        };
        mac = libx.mkHome {
          system = "aarch64-darwin";
          username = "mac";
        };
      };

      darwinConfigurations = {
        mac = libx.mkDarwin {
          username = "mac";
        };
      };

      templates = {
        simple = {
          description = "Minimal flake with only a devshell";
          path = ./templates/simple;
        };
      };
      defaultTemplate = inputs.self.templates.simple;
    };
}
