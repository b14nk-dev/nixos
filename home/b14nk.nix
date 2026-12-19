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
}
