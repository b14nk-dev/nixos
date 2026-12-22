{ ... }:
{

  programs.bat = {
    enable = true;
    config = {
      theme = "ansi";
      pager = "less -FR";
      style = "auto,header-filesize,header";
    };
  };
}
