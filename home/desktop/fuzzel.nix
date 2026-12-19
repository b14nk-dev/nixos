{ ... }:
{
	programs.fuzzel = {
		enable = true;

		settings = {
			main = {
				font = "JetBrainsMono Nerd Font:size=10";
				terminal = "foot";
				layer = "overlay";
				width = 45;
				lines = 10;
				prompt = " ❯ "; 
			};

			colors = {
				background="101010f2";
				text = "e5e5e5ff";
				match = "a9c3dcff";
				selection = "303030ff";
				selection-text = "ffffffff";
				selection-match = "a9c3dcff";
				border = "666666ff";
			};
			border = {
				width = 1;
				radius = 4;
			};
		};
	};
}
