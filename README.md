# nixos-btw

Lean, modular NixOS configuration for a single host (`nixos-btw`) and user
(`b14nk`). Every component uses one palette and font set from
`home/theme/default.nix`: the System 6 base colours from `caio2203/.dotfile`
with blue, green and yellow indication colours, and the DotMatrix font from
`Gissio/font_DotMatrix`.

Stack: dwl (suckless Wayland compositor) via greetd/tuigreet, Quickshell (VIM
mode bar, launcher, power menu, clipboard, notification center and toasts, lock,
polkit, volume/brightness OSD, wallpaper switcher), st (terminal), LibreWolf
(default browser), qutebrowser and Brave Origin, Yazi, tmux, Zsh + Powerlevel10k,
and Nixvim via Home Manager. dwl runs st through XWayland. Keyd provides
Vim-style navigation on Caps Lock and extra Super maps.

## Fresh install

1. Boot a fresh NixOS install and log in as `b14nk`.
2. Copy this repository onto the machine **outside** `/etc/nixos` (for example
   `~/nixos-btw`).
3. Run the bootstrap script:

   ```bash
   ./bootstrap            # prompts to reboot when done
   ./bootstrap --no-reboot
   ```

The script:

- copies the repository to `~/.b14nk` (or uses it in place if already there)
- preserves the machine's `hardware-configuration.nix` from `/etc/nixos`
- backs up an existing `/etc/nixos` directory and links `/etc/nixos -> ~/.b14nk`
- enables flakes for the rebuild and runs
  `sudo nixos-rebuild switch --flake /etc/nixos#nixos-btw`
- prompts for a `b14nk` password if one is not set
- offers to reboot (needed for the clean greetd/dwl session)

`hardware-configuration.nix` is machine-specific; do not reuse it on another
machine.

## Daily use

```bash
rebuild        # alias for sudo nixos-rebuild switch --flake /etc/nixos#nixos-btw
update         # alias for nix flake update --flake /etc/nixos
nconf          # cd ~/.b14nk
nix fmt        # format Nix files with nixfmt
nix develop    # dev shell with nixfmt, statix, deadnix, nil
nix flake check
```

New terminal windows start in the most recently used directory of an open
terminal. Tmux uses `Ctrl+Space` as its prefix. Use `Ctrl+Space` then `|` or
`-` to split,
`h/j/k/l` to move between panes, `H/J/K/L` to resize, and `c` to open a
window in the current directory. Mouse support is on; copy in vi mode with
`v` to begin selecting, then `y` to copy to the Wayland clipboard. Reload with
`Ctrl+Space` then `r`.

`Super+grave` toggles the persistent floating quake terminal at the top of the
screen. It starts in the latest open terminal directory and has no slide
animation under dwl.

## Key bindings (Super = Mod)

| Keys | Action |
| --- | --- |
| `Super+Return` | open st |
| `Super+grave` | toggle the floating quake terminal |
| `Super+Space` | open/close Quickshell launcher |
| `Super+B` | open LibreWolf |
| `Super+Shift+P` | project picker from zoxide history (type, Enter opens st there) |
| `Super+E` | open Thunar |
| `Super+Q` | close window |
| `Super+T` / `Super+F` | toggle floating / fullscreen |
| `Super+H J K L` | focus window left/down/up/right |
| `Super+1..9` / `Super+Shift+1..9` | view / move window to tag |
| `Super+Shift+Space` | next layout (tile, floating, monocle) |
| `Super+Shift+V` | clipboard history (search, Enter copy, Delete remove) |
| `Super+X` | power menu (Lock, Logout, Suspend, Reboot, Shutdown) |
| `Super+N` | notification center (j/k move, Enter open, x delete, c clear, d DND) |
| `Super+W` | wallpaper switcher (h/l or arrows, Enter apply) |
| `Super+Escape` / `Super+I` / `Super+;` | bar VIM mode: NORMAL / INSERT / COMMAND |
| `Super+;` then type + Enter | run a single-line command from the bar (no output, returns to NORMAL) |
| `Super+Shift+L` | lock screen (also auto-locks after 5 min) |
| `Super+Shift+M` | quit dwl |
| `Print` / `Shift+Print` | full / region screenshot |

Volume, microphone, brightness and media keys work as before.

## Layout

- `system/` — NixOS modules (boot, greetd, audio, network, users, keyd, dwl, …)
- `system/dwl/` — dwl package, generated `config.h`, key bindings, startup
- `home/` — Home Manager modules: core, shell, desktop, terminal, development
- `home/theme/default.nix` — single source of truth for colours and fonts
- `home/desktop/quickshell/` — QML shell (bar, launcher, notifications, lock)
- `home/desktop/browsers/` — LibreWolf, qutebrowser and Brave Origin theming
- `packages/` — DotMatrix font package and st overlays/patches (scrollback)
- `fonts/` — local DotMatrix OTF files used by the font package
- `wallpapers/` — available wallpapers exposed under `~/.local/share/wallpapers`
- `extra_packages` — user-installed external tools kept alongside Nix (nvm/freebuff/codex)
- `bootstrap` — first-boot setup script

Notes:

- The top bar uses icons and is clickable: click a tag to view it, click the
  layout symbol to cycle layouts, click or scroll the volume icon to mute or
  change volume, click the clock icon for a calendar, and click the menu or
  power icon for the launcher or power menu. Colour is used only for state
  indications (occupied/urgent tags, mute, errors, urgent notifications,
  VIM mode badge and today), not for normal UI. The notification bell opens the
  center and shows the unread count. Volume and brightness changes show a short
  on-screen display.
- COMMAND mode replaces the bar with one input line. Enter runs the command in
  a shell with no output and returns to NORMAL. Escape cancels. Up/Down recalls
  the session command history. The command runs in the last terminal directory.
- The bar title shows the last terminal directory, git branch and a `*` when
  the working tree has changes. Zsh updates this after each prompt. `proj` in a
  terminal picks a project with zoxide and enters it; `Super+Shift+P` opens the
  same project list in the launcher.
- Keyd: Caps Lock is a Vim navigation layer (h/j/k/l) and Esc, `leftcontrol`
  becomes Alt, `leftalt` becomes Control, `leftmeta` opens the `super` layer
  with `[super:M]` insert/cut/copy/paste maps. See `system/keyd.nix`.
- Wallpapers come from `~/.local/share/wallpapers`. The switcher saves the
  choice to `~/.cache/current_wallpaper`. Live wallpaper is not included.
- LibreWolf is the default browser. It uses the monochrome theme through
  `userChrome.css`, `userContent.css`, dark mode and DotMatrix font settings.
  qutebrowser uses the same colours and fonts in its settings. Brave Origin
  runs with dark mode, the black theme colour and a system policy; some Brave
  UI and font details remain controlled by Chromium/GTK.
- st uses XWayland because suckless st is an X11 program. dwl enables XWayland
  for it. st includes scrollback: mouse wheel scrolls the terminal history,
  and Shift+PageUp / Shift+PageDown scroll by page. Full-screen apps keep their
  own wheel handling.
- The DotMatrix font files are kept in `fonts/`, so the build does not need the
  network for fonts.
- DotMatrix lacks some icon glyphs; Hack Nerd Font stays as fallback.

Keep every code/config file at or below 70 lines.
