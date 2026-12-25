{
  description = "Lean, modular NixOS TUI development system";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    rust-overlay = {
      url = "github:oxalica/rust-overlay";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixvim.url = "github:nix-community/nixvim";

    claude-desktop = {
      url = "github:danielbodart/claude-desktop";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      home-manager,
      nixvim,
      claude-desktop,
      rust-overlay,
      ...
    }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs {
        inherit system;
        overlays = [ rust-overlay.overlays.default ];
      };
      devTools = with pkgs; [
        nixfmt
        statix
        deadnix
        nil
      ];
    in
    {
      nixosConfigurations.nixos-btw = nixpkgs.lib.nixosSystem {
        inherit system;
        specialArgs = { inherit rust-overlay; };
        modules = [
          ./configuration.nix
          home-manager.nixosModules.home-manager
          {
            home-manager = {
              useGlobalPkgs = true;
              useUserPackages = true;
              extraSpecialArgs = { inherit claude-desktop; };
              backupFileExtension = "backup";
              users.b14nk.imports = [
                nixvim.homeModules.nixvim
                ./home/b14nk.nix
              ];
            };
          }
        ];
      };

      formatter.${system} = pkgs.nixfmt;
      devShells.${system}.default = pkgs.mkShell { packages = devTools; };
      checks.${system}.nixos-btw =
        self.nixosConfigurations.nixos-btw.config.system.build.toplevel;
    };
}
