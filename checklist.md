# NixOS Power-Programmer Bootstrap — Checklist

Goal: clone repo → fully working, consistent, TUI-styled NixOS development system (palette from `colorscheme.css`), with declarative Neovim/Hyprland configs in Nix.

---

## Phase 0 — Decisions (locked in)

- [x] **Neovim approach**: **Nixvim** via Home Manager — options/keymaps/LSP/treesitter/plugins in Nix; `extraConfigLua` only for unsupported mini.nvim pieces.
- [x] **Hyprland format**: **Keep Lua, generate from Nix** — preserve current Lua API, generate `.lua` files from shared Nix data (palette, binds, rules) instead of symlinking static files.
- [x] **Login flow**: **greetd + tuigreet** themed to palette, launching Hyprland through UWSM.
- [x] **Bootstrap scope**: **simple post-install script** — run after fresh NixOS install on first boot (no disko/fresh-disk partitioning).
- [x] **Reusability**: **single host, tidy** — keep `b14nk`/`nixos-btw` hardcoded; parameterize later if needed.
- [x] **Rust**: **declarative via rust-overlay** — pin toolchain + components in Nix; remove imperative rustup activation script.
- [x] **Optional extras**: **none / essentials only** — skip zellij, difftastic, broot, trash-cli, restic for now.

---

## Phase 1 — Foundation cleanup (do before adding tools)

- [x] Shell aliases aligned with design: `rebuild`/`update` use `/etc/nixos` (symlink to `~/.b14nk`), `nconf` = `cd $HOME/.b14nk`.
- [ ] Canonical repo location is real directory `~/.b14nk`; bootstrap copies repo contents there if not already present; `/etc/nixos -> ~/.b14nk`.
- [x] Fix remaining hardcoded repo path: `functions.zsh` must be sourced from HM store (`source ${./functions.zsh}`) instead of `~/Projects/nixos/...`.
- [ ] Wire `p10k.zsh` once through HM (`home.file.".p10k.zsh"` + sourced in `initContent`).
- [~] Remove hardcoded external paths: `~/.nvm` block removed; codex CLI `PATH` entry pending
- [~] Create a single **theme module** (created; foot/waybar/fuzzel/mako/hyprlock done; hyprland + neovim pending) (`lib/theme.nix` or `modules/theme/default.nix`) exposing the `colorscheme.css` palette; refactor foot, waybar, fuzzel, mako, hyprlock, hyprland, neovim colorscheme to consume it instead of duplicating hex values.
- [x] De-duplicate packages: system `environment.systemPackages` should hold system essentials only; move CLI/dev/desktop apps to HM modules (many are in both today).
- [ ] Rename `utilites.nix`, normalize indentation (tabs/spaces mixed), rename/normalize style.
- [ ] Resolve root clutter: wire or delete `extra_packages`, move `clear_more_older_enteries` into docs, link `wallpapers/` from HM, replace `colorscheme.css` with theme module (or keep as generated artifact).
- [x] Set explicit `nixpkgs.config.allowUnfree` if needed, `nix.settings.auto-optimise-store`, `trusted-users`.
- [ ] Add user password strategy (`hashedPassword` or documented `passwd` step in bootstrap).
- [ ] Add `treefmt`/`nixfmt`, `statix`, `deadnix`, `nil` as dev tooling; add flake `formatter` + `checks`.
- [ ] Decide `flake.nix` input tracking: use a real branch like `nixos-26.05` or `nixos-unstable` instead of bare `github:NixOS/nixpkgs`.

---

## Phase 2 — Power tools (all via HM, not systemPackages)

Already present: `jq`, `ripgrep`, `fd`, `btop`, `tree`, `git`, `gh`, `fastfetch`, `cliphist`, `grim/slurp`, etc.

### Navigation / files / search (essential)
- [x] `yazi` + deps (`ffmpegthumbnailer`, `poppler`, `fd`, `ripgrep`, `fzf`, `jq`, `imagemagick`, `chafa`, `file`) with shell wrapper (`y` on exit) and palette-matched `theme.toml`.
- [x] `zoxide` + zsh integration (`z`/`zi`).
- [x] `fzf` + zsh integration, palette colors.
- [x] `eza` (replace `ls` aliases), `bat` (+ generated theme from palette), `tealdeer`.

### CLI data / dev power tools
- [x] `yq-go`, `sd`, `xh`, `dust`, `duf`, `procs`, `hyperfine`, `tokei`, `ast-grep`, `just`, `watchexec`, `entr`.
- [x] `lazygit`, `delta` (git pager).
- [ ] `ncdu` or `gdu`.
- [ ] `lsof`, `strace`, `sysstat`, `lm_sensors`, `smartmontools`, `nvtop`, `bandwhich` (as relevant).

### Dev environment / Nix tooling
- [x] `direnv` + `nix-direnv`, zsh hook.
- [x] Replace `nvm` with declarative `fnm` (or `mise`), configured in HM.
- [x] Rust via `rust-overlay`: pinned toolchain + `rust-analyzer`, `rustfmt`, `clippy`; remove `home.activation.rustupInit`.
- [ ] Keep `uv` (already declarative); add `cachix` optional.

### Terminal workflow
- [ ] Keep `p10k`, but ensure prompt colors match palette.
- [ ] Theme everything from shared palette: `bat`, `btop`, `yazi`, `fzf`, `eza`/`vivid`, `delta`, `lazygit`, zsh aliases.

---

## Phase 3 — Neovim → declarative `.nix`

- [x] Remove `xdg.configFile."nvim".source = ./nvim` and `sideloadInitLua = true` once migrated (they conflict with generated config).
- [x] Move plugin list (mini-*, oil, nvim-lint, treesitter) to Nix plugin declarations.
- [x] Move treesitter languages to declarative list (using `plugins.treesitter.grammarPackages`).
- [x] Move LSP servers from `home.packages` / global packages into Neovim's `extraPackages` (wrapped with the editor).
- [x] Convert `lsp/*.lua` server configs + `vim.lsp.enable` list to declarative LSP config (12 data servers in Nix modules, 5 callback servers in Lua), per-server `lsp/` modules.
- [~] Convert `lua/options.lua`, `keymaps.lua`, `autocmd.lua`, `diagnostics.lua`, `formatting.lua`, `commands.lua`, `statusline.lua` to structured options where supported.
  - [x] options + simple keymaps → `options.nix` / `keymaps.nix`
  - [x] autocmd.lua → `autoCmd`
  - [x] diagnostics.lua → keymap
  - [x] insert-mode keymaps from `extraConfigLua` → `keymaps.nix`
  - [ ] formatting.lua, statusline.lua (keep as generated/extra Lua for now)
- [ ] Mini plugin configs and unsupported pieces: Nix strings (`extraConfigLua`) or generated Lua files.
- [ ] Generate `colors/b14nk.lua` from central theme palette or keep as packaged static asset.
- [ ] Keep `ftdetect/docker.lua` and lint config either as extra Lua or Nix equivalents.

---

## Phase 4 — Hyprland → declarative `.nix`

- [ ] Keep Lua API; generate `.lua` modules from Nix via `xdg.configFile.*.text` (replacing static `source = ./file.lua` links).
- [ ] Convert appearance/input/windowrules/keybindings/monitors/autostart to Nix data rendered into Lua.
- [ ] Generate all border/color values from central theme palette.
- [ ] Move monitor config out of generic config into host-specific module (hardware-dependent).
- [ ] Move autostart + clipboard watchers to HM `systemd.user.services` if usable, instead of `hl.on("hyprland.start")`.
- [ ] Move waybar/mako/fuzzel/thunar/etc. from system `environment.systemPackages` to HM `programs.*` (remove system duplicates).
- [ ] Add `greetd` + `tuigreet` themed to palette, launching Hyprland via UWSM.
- [ ] Add missing Hyprland env vars / cursor / XWayland polish (`NIXOS_OZONE_WL`, `XCURSOR_THEME`, `QT_QPA_PLATFORM`, etc.).

---

## Phase 4b — System optimization / polish

- [ ] `system.autoUpgrade` or documented manual upgrade workflow.
- [ ] Laptop/AMD power tuning: `power-profiles-daemon` or `tlp`, `thermald`/`amd_pstate`, battery-aware hypridle.
- [ ] `boot.kernelParams`/sysctl for dev (inotify watches, swappiness, zram if desired).
- [ ] Networking/security review: firewall defaults, no SSH enabled, secrets management (`sops-nix`/`agenix`) before adding credentials.
- [ ] Backup tool skipped for now (not part of bootstrap).

---

## Phase 5 — Post-install bootstrap script

Run after a fresh NixOS install and first boot into the system. Single host (`b14nk`/`nixos-btw`), no disko/fresh-disk partitioning.

- [ ] Document host/user/hardware assumptions; `hardware-configuration.nix` is machine-specific and should be generated on the target.
- [ ] Add a simple `bootstrap.sh`:
  - [ ] ensure flakes enabled
  - [ ] copy repo contents to `$HOME/.b14nk` if not already running from there
  - [ ] run `nixos-generate-config --show-hardware-config` for current machine (write into `~/.b14nk`)
  - [ ] symlink `/etc/nixos -> $HOME/.b14nk`
  - [ ] `nixos-rebuild switch --flake /etc/nixos#nixos-btw`
  - [ ] print post-steps (set password, reboot)
- [ ] Add `README` runbook and `flake.nix` outputs: `formatter`, `devShell`, `checks`.
- [ ] Verify from clean install state: `nix flake check`, `nixos-rebuild build`, then `switch`; confirm HM has no backup-file collisions.

---

## Locked Decisions Summary

| Decision | Choice |
|---|---|
| Neovim | Nixvim via Home Manager |
| Hyprland | Keep Lua API, generate `.lua` from Nix |
| Login | greetd + tuigreet (themed) |
| Bootstrap | Post-install script after fresh NixOS first boot |
| Host model | Single host, tidy (`b14nk` / `nixos-btw`) |
| Rust | Declarative via rust-overlay |
| Optional extras | Essentials only (no zellij, difftastic, broot, trash-cli, restic) |
