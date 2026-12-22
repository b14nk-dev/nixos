{ pkgs, ... }:
let
  theme = import ../theme;
in
{
  programs.yazi = {
    enable = true;
    enableZshIntegration = true;
    shellWrapperName = "y";

    extraPackages = with pkgs; [
      file
      fd
      ripgrep
      fzf
      jq
      ffmpegthumbnailer
      poppler
      imagemagick
      chafa
      mediainfo
      unar
    ];

    settings = {
      log.enable = false;
      mgr = {
        show_hidden = false;
        sort_by = "natural";
        sort_dir_first = true;
        sort_reverse = false;
        show_symlink = true;
      };
    };
    theme = {
      filetype.rules = [
        {
          mime = "image/*";
          fg = "#${theme.purple}";
        }
        {
          mime = "{audio,video}/*";
          fg = "#${theme.warning}";
        }
        {
          mime = "application/{zip,rar,7z*,tar,gzip,xz,zstd,bzip*,lzma,compress,archive,cpio,arj,tar-gz}";
          fg = "#${theme.error}";
        }
        {
          mime = "application/{pdf,doc,ppt,xls}";
          fg = "#${theme.success}";
        }

        {
          url = "**/*.nix";
          fg = "#${theme.info}";
        }
        {
          url = "**/*.lua";
          fg = "#${theme.info}";
        }
        {
          url = "**/*.rs";
          fg = "#${theme.success}";
        }
        {
          url = "**/*.py";
          fg = "#${theme.success}";
        }
        {
          url = "**/*.js";
          fg = "#${theme.success}";
        }
        {
          url = "**/*.ts";
          fg = "#${theme.success}";
        }
        {
          url = "**/*.tsx";
          fg = "#${theme.success}";
        }
        {
          url = "**/*.md";
          fg = "#${theme.textSecondary}";
        }
      ];
    };
  };
}
