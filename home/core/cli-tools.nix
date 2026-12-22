{ pkgs, ... }:
{
  home.packages = with pkgs; [
    yq-go
    sd
    xh
    dust
    duf
    procs
    hyperfine
    tokei
    ast-grep
    just
    watchexec
    entr
    ncdu
    lsof
    strace
    sysstat
    lm_sensors
    smartmontools
    nvtop
    bandwhich
  ];
}
