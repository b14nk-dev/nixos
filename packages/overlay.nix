final: prev:
{
  dotmatrix-font = prev.callPackage ./dotmatrix-font.nix { };
  dwlmsg = prev.callPackage ./dwlmsg.nix { };

  keyd = prev.keyd.overrideAttrs (old: {
    patches = (old.patches or [ ]) ++ [ ./keyd-unknown-key.patch ];
  });

  st-dotmatrix = prev.st.override {
    patches = [
      ./st-theme.patch
      ./st-scrollback.patch
      ./st-scrollback-mouse.patch
      ./st-scrollback-altscreen.patch
    ];
  };

  st-cwd = final.writeShellScriptBin "st-cwd" ''
    state_dir="''${XDG_CACHE_HOME:-$HOME/.cache}/terminal-cwds"
    target=""
    if [ "''${ST_CWD_KEEP:-0}" != 1 ] && [ -d "$state_dir" ]; then
      while read -r _ marker; do
        pid="''${marker##*/}"
        [ -n "$pid" ] || continue
        case "$pid" in *[!0-9]*) continue ;; esac
        kill -0 "$pid" 2>/dev/null || continue
        IFS= read -r candidate < "$marker" || continue
        if [ -d "$candidate" ]; then
          target="$candidate"
          break
        fi
      done < <(find "$state_dir" -maxdepth 1 -type f \
        -printf '%T@ %p\n' | sort -rn)
    fi
    [ -z "$target" ] || cd -- "$target" || exit
    exec ${final.st-dotmatrix}/bin/st "$@"
  '';
}
