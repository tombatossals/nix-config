{
  description = "NixOS configurations";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

    lazyvim-nix = {
      url = "github:pfassina/lazyvim-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    herdr = {
      url = "github:ogulcancelik/herdr";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    agenix = {
      url = "github:ryantm/agenix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    rex = {
      url = "https://pkgs.superlogical.com/rex/nix/stable.tar.gz";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = inputs @ { self, nixpkgs, home-manager, herdr, ... }: {
    nixosConfigurations = {
      pulsar = nixpkgs.lib.nixosSystem {
        system = "aarch64-linux";

        specialArgs = {
          inherit inputs self;
        };

        modules = [
          inputs.home-manager.nixosModules.home-manager

          ./hosts/pulsar
        ];
      };

      mimir = nixpkgs.lib.nixosSystem {
        system = "aarch64-linux";

        specialArgs = {
          inherit inputs self;
          host = "mimir";
        };

        modules = [
          inputs.home-manager.nixosModules.home-manager

          ./hosts/mimir
        ];
      };
    };

    homeConfigurations = {
      "dave@ares" = home-manager.lib.homeManagerConfiguration {
        pkgs = import nixpkgs {
          system = "aarch64-darwin";
          config = {
            allowUnfreePredicate = pkg:
              builtins.elem (nixpkgs.lib.getName pkg) [
                "oracle-instantclient"
                "sqlcl"
              ];
            };
          };

        extraSpecialArgs = { 
          inherit inputs self;
          rebuildCommand = "nix run github:nix-community/home-manager/release-26.11 -- switch --flake ~/nix-config#dave@ares";
        };

        modules = [
          ./hosts/ares/home.nix
        ];
      };

      "vrubert@haddock" = home-manager.lib.homeManagerConfiguration {
        pkgs = import nixpkgs {
          system = "aarch64-darwin";
          config = {
            allowUnfreePredicate = pkg:
              builtins.elem (nixpkgs.lib.getName pkg) [
                "oracle-instantclient"
                "sqlcl"
              ];
            };
          };

        extraSpecialArgs = {
          inherit inputs self;
          rebuildCommand = "nix run github:nix-community/home-manager/release-26.11 -- switch --flake ~/nix-config#vrubert@haddock";
        };

        modules = [
          ./hosts/haddock/home.nix
        ];
      };

      "dave@hades" = home-manager.lib.homeManagerConfiguration {
        pkgs = import nixpkgs {
          system = "x86_64-linux";
        };

        extraSpecialArgs = {
          inherit inputs self;
          rebuildCommand = "nix run github:nix-community/home-manager/release-26.11 -- switch --flake ~/nix-config#dave@hades";
        };

        modules = [
          ./hosts/hades/home.nix
        ];
      };

      # calipso — Windows 11 Pro; home-manager corre dentro de WSL2. El nombre
      # sigue la convención `$USER@$(hostname)` de la WSL (usuario `nixos`,
      # hostname heredado de Windows), así que `home-manager switch --flake`
      # lo encuentra sin tener que indicar `#nixos@calipso-win`.
      "nixos@calipso-win" = home-manager.lib.homeManagerConfiguration {
        pkgs = import nixpkgs {
          system = "x86_64-linux";
        };

        extraSpecialArgs = {
          inherit inputs self;
          rebuildCommand = "nix run github:nix-community/home-manager/release-26.11 -- switch --flake ~/nix-config#nixos@calipso-win";
        };

        modules = [
          ./hosts/calipso/home.nix
        ];
      };
    };

    # `nix fmt`. alejandra es el mismo formateador que ya usa lazyvim
    # (ver home/profiles/dev/lazyvim.nix).
    formatter = nixpkgs.lib.genAttrs [
      "aarch64-darwin"
      "aarch64-linux"
      "x86_64-linux"
    ] (system: nixpkgs.legacyPackages.${system}.alejandra);

  };
}
