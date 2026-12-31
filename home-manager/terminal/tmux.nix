{
  programs.tmux = {
    enable = true;
    shortcut = "z";
    keyMode = "vi";
    mouse = true;
    sensibleOnTop = false;
    extraConfig = ''
      set-option -g status off
      set-option -g set-titles on
      set-option -g set-titles-string '#{session_name} (tmux)'

      # True color settings
      set -g default-terminal tmux-256color
      set -ag terminal-overrides ",$TERM:Tc"

      # Undercurl settings
      set -as terminal-overrides ',*:Smulx=\E[4::%p1%dm'  # undercurl support
      set -as terminal-overrides ',*:Setulc=\E[58::2::%p1%{65536}%/%d::%p1%{256}%/%{255}%&%d::%p1%{255}%&%d%;m'  # underscore colours - needs tmux-3.0
    '';
  };
}
