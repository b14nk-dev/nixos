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
      ls = "ls -l";
      lsa = "la -la";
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

      export NVM_DIR="$HOME/.nvm"

      [[ -s "$NVM_DIR/nvm.sh" ]] && source "$NVM_DIR/nvm.sh"
      [[ -s "$NVM_DIR/bash_completion" ]] && source "$NVM_DIR/bash_completion"
      export PATH="$HOME/.codex/packages/standalone/releases/0.179.0-x86_64-unknown-linux-musl/bin:$PATH"

      [[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

      [[ ! -f ~/Projects/nixos/home/shell/functions.zsh ]] || source ~/Projects/nixos/home/shell/functions.zsh
    '';
  };
}
