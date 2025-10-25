{
  description = "Vincent's NixOS/Niri Flake Configuration";

  inputs = {
    # Use the stable release channel for the latest stable version
    nixpkgs.url = "github:Nixos/nixpkgs/nixos-24.05";
    # Home Manager for user-specific configs
    home-manager.url = "github:nix-community/home-manager/release-24.05";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";

    # Catppuccin theme integration
    catppuccin.url = "github:catppuccin/nix";

    # Stylix for system-wide theming
    stylix.url = "github:danth/stylix";
    stylix.inputs.nixpkgs.follows = "nixpkgs";

    # Niri window manager
    niri.url = "github:sodiboo/niri-flake";
    niri.inputs.nixpkgs.follows = "nixpkgs";

    # UWMS session manager
    uwsm.url = "github:ublue-os/uwsm";
    uwsm.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs = { self, nixpkgs, home-manager, catppuccin, stylix, niri, uwsm, ... }:
  let
    system = "x86_64-linux";
    username = "vincent";
    pkgs = nixpkgs.legacyPackages.${system};
  in
  {
    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
      inherit system;
      modules = [
        # Main configuration file
        ./configuration.nix

        # Stylix theming module
        stylix.nixosModules.default

        # Home Manager integration
        home-manager.nixosModules.home-manager {
          home-manager.useGlobalPkgs = true;
          home-manager.useUserPackages = true;
          home-manager.users.${username} = import ./home-manager/home.nix {
            inherit pkgs username catppuccin stylix;
          };
        }
      ];
    };
  };
}