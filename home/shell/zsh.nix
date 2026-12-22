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
      ls = "eza -l --icons=always";
      lsa = "eza -la --icons=always";
      ll = "eza -lah --icons=always --git";
      la = "eza -A --icons=always";
      ".." = "cd ..";
      "..." = "cd ../..";
      rebuild = "sudo nixos-rebuild switch --flake /etc/nixos#nixos-btw";
      update = "nix flake update --flake /etc/nixos";
      nconf = "cd $HOME/.b14nk";
    };

    initContent = ''
      setopt AUTO_CD
      setopt INTERACTIVE_COMMENTS

      export PATH="$HOME/.codex/packages/standalone/releases/0.179.0-x86_64-unknown-linux-musl/bin:$PATH"

      [[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

      source ${./functions.zsh}
    '';
  };
}
