default:
	which bat >/dev/null && bat Justfile || cat Justfile

mk489:
	sudo nixos-rebuild switch --flake .#mk489
mk489b:
	sudo nixos-rebuild boot --flake .#mk489
mk489r:
  nix run nixpkgs#nixos-rebuild -- switch \
  --flake .#mk489 \
  --target-host mk489@192.168.1.67 \
  --build-host mk489@192.168.1.67 \
  --ask-sudo-password

optiplex:
	sudo nixos-rebuild switch --flake .#optiplex
optiplexb:
	sudo nixos-rebuild boot --flake .#optiplex
optiplexr:
  nix run nixpkgs#nixos-rebuild -- switch \
  --flake .#optiplex \
  --target-host optiplex@192.168.1.70 \
  --build-host optiplex@192.168.1.70 \
  --ask-sudo-password

optiplexh:
	nix run nixpkgs#home-manager -- build --flake .#optiplex
	nix run nixpkgs#home-manager -- switch --flake .#optiplex

mac:
  sudo darwin-rebuild switch --flake .#mac

mach:
	nix run nixpkgs#home-manager -- build --flake .#mac
	nix run nixpkgs#home-manager -- switch --flake .#mac

mk489h:
	nix run nixpkgs#home-manager -- build --flake .#mk489
	nix run nixpkgs#home-manager -- switch --flake .#mk489

check:
  nix flake check
clean:
  nh clean all
update-home:
  nix flake update home-manager unstable
update-proxmox:
  nix flake update proxmox-nixos
update-all:
  nix flake update
