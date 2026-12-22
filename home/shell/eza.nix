{ ... }:
{

  programs.eza = {
    enable = true;
    icons = "always";
    git = true;
    extraOptions = [ "--group-directories-first" ];
  };
}
