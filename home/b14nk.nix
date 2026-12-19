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

			[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

			push() {
				if [[ -z "$1" ]]; then
					echo "Usage: push \"commit message\""
					return 1
				fi
				git add . && git commit -m "$1" && git push 
			}
			'';
		plugins = [
		{
			name = "powerlevel10k";
			src = pkgs.zsh-powerlevel10k;
			file = "share/zsh-powerlevel10k/powerlevel10k.zsh-theme";
		}
		];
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
				pad = "8x8";
				dpi-aware = "yes";
			};

			mouse = {
				hide-when-typing = "yes";
			};

			colors-dark = {
				alpha = 1;

				background = "101010";
				foreground = "e5e5e5";

				regular0 = "101010";
				regular1 = "c98f8f";
				regular2 = "9dbfa7";
				regular3 = "d4b782";
				regular4 = "9db7d1";
				regular5 = "b5a3c7";
				regular6 = "9db7d1";
				regular7 = "d4d4d4";


				bright0 = "666666";
				bright1 = "d9a0a0";
				bright2 = "a9cbaf";
				bright3 = "dfc491";
				bright4 = "a9c3dc";
				bright5 = "c2b1d2";
				bright6 = "a9c3dc";
				bright7 = "ffffff";

				cursor = "090909 eeeeee";

				selection-foreground = "ffffff";
				selection-background = "303030";
				urls = "9db7d1";
			};

			cursor = {
				style = "block";
			};
		};
	};

}
