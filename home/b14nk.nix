{ config, pkgs, ... }:
{
	home.username = "b14nk";
	home.homeDirectory = "/home/b14nk";

	home.stateVersion = "26.11";

	programs.home-manager.enable = true;

	xdg.userDirs = {
		enable = true;
		createDirectories = true;

		desktop = "${config.home.homeDirectory}/Desktop";
		documents = "${config.home.homeDirectory}/Documents";
		download = "${config.home.homeDirectory}/Downloads";
		music = "${config.home.homeDirectory}/Music";
		pictures = "${config.home.homeDirectory}/Pictures";
		videos = "${config.home.homeDirectory}/Videos";
		templates = "${config.home.homeDirectory}/Templates";
		publicShare = "${config.home.homeDirectory}/Public";
	};

	programs.zsh = {
		enable = true;
		enableCompletion = true;
		autosuggestion.enable = true;
		syntaxHighlighting.enable = true;

		history = {
			size = 10000;
			save = 10000;
			share = true;
			ignoreDups = true;
			ignoreSpace = true;
			extended = true;
		};

		shellAliases = {
			ls = "ls -la";
			ll = "ls -lah";
			la = "ls -A";

			rebuild = "sudo nixos-rebuild switch --flake ~/Projects/nixos#nixos-btw";
			update = "nix flake update ~/Projects/nixos";
			nconf = "cd ~/Projects/nixos";
		};

		initContent = ''
			setopt AUTO_CD
			setopt INTERACTIVE_COMMENTS
			'';
	};

	programs.git = {
		enable = true;
		settings = {

			init.defaultBranch = "main";
			pull.rebase = true;
			push.autoSetupRemote = true;
			core.editor = "nvim";
			color.ui = "auto";

		};
	};

	programs.neovim = {
		enable = true;
		defaultEditor = true;
		viAlias = true;
		vimAlias = true;
	};


	fonts.fontconfig.enable = true;

	home.packages = with pkgs; [
		nerd-fonts.jetbrains-mono
	];

	programs.foot = {
		enable = true;

		settings = {
			main = {
				font = "JetBrainsMono Nerd Font:size=10";
				pad = "10x10";
				dpi-aware = "yes";
			};

			mouse = {
				hide-when-typing = "yes";
			};

			colors-dark = {
				alpha = 0.96;

				foreground = "e5e5e5";
				background = "101010";
				
				regular0 = "171717";
				regular1 = "c08080";
				regular2 = "9eae9a";
				regular3 = "c2b18a";
				regular4 = "91a9bd";
				regular5 = "b09bbd";
				regular6 = "91b4b4";
				regular7 = "d4d4d4";


				bright0 = "666666";
				bright1 = "d69a9a";
				bright2 = "b2c0ac";
				bright3 = "d5c29b";
				bright4 = "a4b9cc";
				bright5 = "c2afd0";
				bright6 = "a4c4c4";
				bright7 = "ffffff";
			};
		};
	};

}
