{ ... }:
let
  theme = import ../theme;
  byMime = pattern: color: {
    mime = pattern;
    fg = "#${color}";
  };
  byUrl = pattern: color: {
    url = pattern;
    fg = "#${color}";
  };
in
{
  programs.yazi.theme.filetype.rules = [
    (byMime "image/*" theme.purple)
    (byMime "{audio,video}/*" theme.warning)
    (byMime "application/{zip,rar,7z*,tar,gzip,xz,zstd,bzip*,lzma,compress,archive,cpio,arj,tar-gz}" theme.error)
    (byMime "application/{pdf,doc,ppt,xls}" theme.success)
    (byUrl "**/*.nix" theme.info)
    (byUrl "**/*.lua" theme.info)
    (byUrl "**/*.rs" theme.success)
    (byUrl "**/*.py" theme.success)
    (byUrl "**/*.js" theme.success)
    (byUrl "**/*.ts" theme.success)
    (byUrl "**/*.tsx" theme.success)
    (byUrl "**/*.md" theme.textSecondary)
  ];
}
