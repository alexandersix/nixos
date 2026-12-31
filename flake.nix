{
  description = "Alexander's NixOS and macOS configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    nixpkgsUnstable.url = "github:NixOS/nixpkgs/nixos-unstable";

    rust-overlay = {
      url = "github:oxalica/rust-overlay";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-darwin = {
      url = "github:nix-darwin/nix-darwin/nix-darwin-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    cliamp.url = "github:bjarneo/cliamp";

    mangowm = {
      url = "github:mangowm/mango";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    noctalia-greeter = {
      url = "github:noctalia-dev/noctalia-greeter";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Noctalia's cached branch intentionally uses its own nixpkgs revision so
    # that packages can be downloaded from the project's binary cache.
    noctalia.url = "github:noctalia-dev/noctalia/cachix";

    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake/beta";
      inputs.nixpkgs.follows = "nixpkgsUnstable";
      inputs.home-manager.follows = "home-manager";
    };
  };

  outputs = inputs @ {
    cliamp,
    home-manager,
    mangowm,
    nixpkgs,
    nix-darwin,
    nixpkgsUnstable,
    noctalia,
    noctalia-greeter,
    rust-overlay,
    ...
  }: let
    system = "x86_64-linux";
    pkgs = nixpkgs.legacyPackages.${system};
    herdrCore = pkgs.callPackage ./packages/herdr-core.nix {};
    herdrApp = pkgs.callPackage ./packages/herdr-app.nix {herdr-core = herdrCore;};
    pkgsUnstable = import nixpkgsUnstable {
      inherit system;
      config.allowUnfreePredicate = package:
        builtins.elem (nixpkgs.lib.getName package) [
          "1password"
          "1password-cli"
          "davinci-resolve-studio"
          "discord"
          "steam"
          "steam-unwrapped"
          "zoom"
        ];
    };
    setup = pkgs.writeShellApplication {
      name = "nixos-setup";
      runtimeInputs = [
        pkgs.coreutils
        pkgs.findutils
        pkgs.gh
        pkgs.git
      ];
      text = builtins.readFile ./scripts/setup.sh;
    };
    installPrivateFonts = pkgs.writeShellApplication {
      name = "install-private-fonts";
      runtimeInputs = [pkgs.nix];
      text = builtins.readFile ./scripts/install-private-fonts.sh;
    };
  in {
    packages.${system} = {
      herdr-core = herdrCore;
      herdr-app = herdrApp;
      laravel-cli = pkgs.callPackage ./packages/laravel-cli.nix {};
    };

    nixosConfigurations.desktop = nixpkgs.lib.nixosSystem {
      inherit system;
      specialArgs = {inherit inputs pkgsUnstable;};

      modules = [
        ./hosts/desktop
        {nixpkgs.overlays = [rust-overlay.overlays.default];}
        home-manager.nixosModules.home-manager
        mangowm.nixosModules.mango
        noctalia.nixosModules.default
        noctalia-greeter.nixosModules.default
      ];
    };

    darwinConfigurations.macbook-pro = nix-darwin.lib.darwinSystem {
      modules = [
        ./hosts/macbook-pro
        home-manager.darwinModules.home-manager
      ];
    };

    apps.${system} = {
      setup = {
        type = "app";
        program = "${setup}/bin/nixos-setup";
        meta.description = "Prepare hardware, user, and private configuration repositories";
      };

      install-private-fonts = {
        type = "app";
        program = "${installPrivateFonts}/bin/install-private-fonts";
        meta.description = "Add locally supplied licensed fonts to the Nix store";
      };
    };

    formatter.${system} = pkgs.alejandra;
    formatter.aarch64-darwin = nixpkgs.legacyPackages.aarch64-darwin.alejandra;
  };
}
