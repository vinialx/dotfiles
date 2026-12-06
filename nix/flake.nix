{
  description = "nixos nitro-v15 configuration";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    # Obsidian 1.14.5
    nixpkgs-obsidian.url = "github:NixOS/nixpkgs/171a0778e60a9b2b590185ae80358ea8c5ad6d27";

    dam-fc = {
      url = "github:PXDiv/Div-Acer-Manager-Fan-Controls";
      flake = false;
    };

    superfile = {
      url = "github:yorukot/superfile";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    spotifast = {
      url = "github:crmne/spotifast";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    mac-style-plymouth = {
      url = "github:SergioRibera/s4rchiso-plymouth-theme";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    home-manager = {
      url = "github:nix-community/home-manager/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # dux shell suite.
    dms = {
      url = "github:duxlabs-dev/dux-shell/stable";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    dux-greeter = {
      url = "github:duxlabs-dev/dux-greeter";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    dsearch = {
      url = "github:duxlabs-dev/dux-search";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    dfiles = {
      url = "github:duxlabs-dev/dux-files";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      nixpkgs-obsidian,
      mac-style-plymouth,
      home-manager,
      ...
    }@inputs:
    let
      system = "x86_64-linux";

      pkgs = import nixpkgs {
        inherit system;
      };

      obsidianPkgs = import nixpkgs-obsidian {
        inherit system;
        config.allowUnfree = true;
      };

    in
    {
      formatter.${system} = pkgs.nixfmt;

      devShells.${system} = {
        typescript = import ./devshells/typescript.nix {
          inherit pkgs;
        };

        nestjs = import ./devshells/nestjs.nix {
          inherit pkgs self;
        };

        java = import ./devshells/java.nix {
          inherit pkgs;
        };

        go = import ./devshells/golang.nix {
          inherit pkgs;
        };

        python = import ./devshells/python.nix {
          inherit pkgs;
        };

        lua = import ./devshells/lua.nix {
          inherit pkgs;
        };

        c = import ./devshells/clang.nix {
          inherit pkgs;
        };
      };

      nixosConfigurations = {
        nixos = nixpkgs.lib.nixosSystem {
          inherit system;

          specialArgs = {
            inherit inputs;
          };

          modules = [
            {
              nixpkgs.overlays = [
                mac-style-plymouth.overlays.default

                # Obsidian version pin
                (final: prev: {
                  obsidian = obsidianPkgs.obsidian;
                })
              ];
            }

            ./configuration.nix

            home-manager.nixosModules.home-manager

            {
              home-manager = {
                useGlobalPkgs = true;
                useUserPackages = true;
                backupFileExtension = "bak";

                extraSpecialArgs = {
                  inherit inputs;
                };

                users.vinicius = import ./home.nix;
              };
            }
          ];
        };
      };
    };
}
