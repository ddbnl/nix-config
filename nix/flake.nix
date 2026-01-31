{
  description = "hyprnix";
  inputs = {
    nixpkgs.url = "nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    alejandra.url = "github:kamadorueda/alejandra";
    lazyvim.url = "github:pfassina/lazyvim-nix";
    ags = {
      type = "github";
      owner = "aylur";
      repo = "ags";
      ref = "v1";
    };
    firefox-addons = {
      url = "gitlab:rycee/nur-expressions?dir=pkgs/firefox-addons";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    catppuccin = {
      url = "github:catppuccin/nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    quickshell = {
      url = "git+https://git.outfoxxed.me/outfoxxed/quickshell";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    rust-overlay.url = "github:oxalica/rust-overlay";
  };

  outputs =
    inputs@{
      self,
      nixpkgs,
      home-manager,
      ags,
      nur,
      alejandra,
      lazyvim,
      ...
    }:
    let
      system = "x86_64-linux";
      host = "hyprnix";
      username = "ddb";
    in
    {
      nixosConfigurations.hyprnix = nixpkgs.lib.nixosSystem {
        specialArgs = {
          inherit system;
          inherit inputs;
          inherit username;
          inherit host;
        };
        system = "x86_64-linux";
        modules = [
          {
            nixpkgs.overlays = [ inputs.rust-overlay.overlays.default ];
          }
          ./configuration.nix
          # inputs.distro-grub-themes.nixosModules.${system}.default
          ./modules/overlays.nix # nixpkgs overlays (CMake policy fixes)
          ./modules/quickshell.nix # quickshell module
          ./modules/packages.nix # Software packages
          { nixpkgs.config.allowBroken = true; }
          ./modules/fonts.nix # Fonts packages
          ./modules/portals.nix # portal
          ./modules/theme.nix # Set dark theme
          ./modules/ly.nix # ly greater with matrix animation
          ./modules/nh.nix # nix helper
          inputs.home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.backupFileExtension = "hm-bak";

            home-manager.extraSpecialArgs = {
              inherit
                inputs
                system
                username
                host
                ;
            };

            home-manager.users.${username} = {
              home.username = username;
              home.homeDirectory = "/home/${username}";
              home.stateVersion = "25.11";

              # Import your copied HM modules
              imports = [
                ./modules/home/default.nix
                lazyvim.homeManagerModules.default
              ];

            };
          }

        ];

      };
      formatter.x86_64-linux = alejandra.defaultPackage.x86_64-linux;
    };
}
