{ pkgs, ... }:

{
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    plugins = [
      {
        name = "powerlevel10k";
        src = pkgs.zsh-powerlevel10k;
        file = "share/zsh-powerlevel10k/powerlevel10k.zsh-theme";
      }
    ];

    history = {
      size = 10000;
      save = 10000;
      share = true;
      ignoreDups = true;
      ignoreSpace = true;
      extended = true;
    };

    shellAliases = {
      ll = "ls -lah";
      la = "ls -A";
      ".." = "cd ..";
      "..." = "cd ../..";
      rebuild = "sudo nixos-rebuild switch --flake ~/Projects/nixos#nixos-btw";
      update = "nix flake update --flake ~/Projects/nixos";
      nconf = "cd ~/Projects/nixos";
    };

    initContent = ''
      setopt AUTO_CD
      setopt INTERACTIVE_COMMENTS

      [[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

      [[ ! -f ~/Projects/nixos/home/shell/functions.zsh ]] || source ~/Projects/nixos/home/shell/functions.zsh
    '';
  };
}
