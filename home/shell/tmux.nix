{ ... }:
let
  theme = import ../theme;
in
{
  programs.tmux = {
    enable = true;
    clock24 = true;
    baseIndex = 1;
    escapeTime = 10;
    historyLimit = 50000;
    keyMode = "vi";
    mouse = true;
    terminal = "tmux-256color";
    extraConfig = ''
      set -g focus-events on
      set -g renumber-windows on
      set -g status-interval 5
      set -g status-left-length 40
      set -g status-right-length 60
      set -g status-left '#[bold]#S #[dim]| #[default]'
      set -g status-right '#[dim]%Y-%m-%d #[default]%H:%M'
      set -g status-style 'bg=#${theme.bg},fg=#${theme.fg}'
      set -g window-status-current-style 'bold,reverse'
      set -g pane-border-style 'fg=#${theme.border}'
      set -g pane-active-border-style 'fg=#${theme.focus}'
      set -as terminal-overrides ',*:RGB'

      unbind C-b
      set -g prefix C-Space
      bind C-Space send-prefix
      bind | split-window -h -c '#{pane_current_path}'
      bind - split-window -v -c '#{pane_current_path}'
      bind c new-window -c '#{pane_current_path}'
      bind r source-file ~/.config/tmux/tmux.conf \; display 'Reloaded'
      bind h select-pane -L
      bind j select-pane -D
      bind k select-pane -U
      bind l select-pane -R
      bind H resize-pane -L 5
      bind J resize-pane -D 5
      bind K resize-pane -U 5
      bind L resize-pane -R 5
      bind -T copy-mode-vi y send -X copy-pipe-and-cancel wl-copy
      set -g mode-keys vi
      set -g set-clipboard on
      set -g allow-passthrough on
    '';
  };
}
