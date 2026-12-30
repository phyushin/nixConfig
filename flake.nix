{
  description = "NixOS configuration";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-25.11";
    nixpkgs-unstable.url = "github:nixos/nixpkgs/nixos-unstable";

    headplane = {
      url = "github:tale/headplane/main";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    lanzaboote = {
      url = "github:nix-community/lanzaboote/v1.0.0";
      # Optional but recommended to limit the size of your system closure.
      inputs.nixpkgs.follows = "nixpkgs";
    };

    hyprland = {
      url = "github:hyprwm/Hyprland";
    };

  };

  outputs =
    {
      self,
      nixpkgs,
      nixpkgs-unstable,
      lanzaboote,
      ...
    }@inputs:
    let
      # system = "aarch64-linux";
      system = "x86_64-linux";
      # system = "aarch64-darwin" ## APPLE SILICON
      # system = "x86_64-darwin"  ## APPLE INTEL
      pkgs = import nixpkgs {
        inherit system;
        config = {
          allowUnfree = true;
        };
      };

      # Unstable pkgs, handed to every module via specialArgs as
      # `pkgs-unstable` — no module needs to curry its arguments.
      pkgs-unstable = import nixpkgs-unstable {
        inherit system;
        config.allowUnfree = true;
      };

    in
    {
      nixosConfigurations = {
        # voidsent: test-bed VM (BIOS boot — no lanzaboote).
        voidsent = nixpkgs.lib.nixosSystem {
          inherit system pkgs;
          specialArgs = {
            inherit inputs pkgs-unstable;
          };

          modules = [
            # Host entry point: hardware scan + configuration.
            ./hosts/voidsent

            # Shared dendritic module tree (core, services, apps).
            ./modules
          ];
        };

        gridania = nixpkgs.lib.nixosSystem {
          inherit system pkgs;
          specialArgs = {
            inherit inputs pkgs-unstable;
          };

          modules = [
            lanzaboote.nixosModules.lanzaboote

            # Host entry point: hardware scan + configuration + secure boot.
            ./hosts/gridania

            # Shared dendritic module tree (core, services, apps).
            ./modules
          ];
        };
      };
    };
}
