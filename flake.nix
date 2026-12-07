{
  description = "Nix";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixvim.url = "github:nix-community/nixvim";
  };

  outputs = { nixpkgs, home-manager, nixvim, ... }: {
    nixosConfigurations = {
      macbook = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          ./hosts/macbook/configuration.nix
          home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.sharedModules = [ nixvim.homeModules.nixvim ];
            home-manager.users.reihori = { pkgs, ... }: {
              imports = [ ./home/common.nix ];
              home.packages = with pkgs; [
                # GUI
                brave
                zed-editor
                # CLI
                wl-clipboard
              ];
            };
          }
        ];
      };
    };

    homeConfigurations = {
      "reihori@thinkcentre" = home-manager.lib.homeManagerConfiguration {
        pkgs = import nixpkgs {
          system = "x86_64-linux";
          config.allowUnfree = true;
        };
        modules = [
          ./home/common.nix
          {
            home = {
              username = "reihori";
              homeDirectory = "/home/reihori";
            };
          }
          nixvim.homeModules.nixvim
        ];
      };
    };
  };
}
