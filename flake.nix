{
  description = "NixOS configuration";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.11";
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
          # 26.11: rtl88xxau-aircrack (RTL8812AU dongle driver, pinned to a
          # 2024 driver) is marked broken against the 6.18 kernel. gridania
          # still wants it for monitor mode; downgrade the hard eval error to
          # a warning. If the build itself fails on gridania, drop the package
          # from hosts/gridania.
          problems.handlers.rtl88xxau-aircrack.broken = "warn";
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
            # Host entry point: hardware scan + configuration + services.
            ./hosts/voidsent

            # Shared dendritic module tree (core, apps).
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

            # Host entry point: hardware scan + configuration + services.
            ./hosts/gridania

            # Shared dendritic module tree (core, apps).
            ./modules
          ];
        };
      };
    };
}
