{
	description = "Personal NixOS configuration";
	inputs = {
		nixpkgs.url = "github:NixOS/nixpkgs";

		home-manager = {
			url = "github:nix-community/home-manager/release-26.11";
			inputs.nixpkgs.follows = "nixpkgs";
		};
	};

	outputs = { self, nixpkgs, home-manager, ... }: {
		nixosConfigurations.nixos-btw = nixpkgs.lib.nixosSystem {
		system = "x86_64-linux";
		modules = [
			./configuration.nix
			home-manager.nixosModules.home-manager
			{
			home-manager = {
			useGlobalPkgs = true;
			useUserPackages = true;
			users.b14nk = import ./home/b14nk.nix;
			};
			}
		];
		};
	};
}
