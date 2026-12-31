{ lib, pkgs, ... }:

{
  programs.alacritty = {
    enable = true;
    package = pkgs.alacritty-graphics; # Supports sixel etc.
    settings = {
      window = {
        opacity = 0.9;
        decorations = "None";
        startup_mode = "Maximized";
      };
      font = {
        normal.family = "UbuntuMono Nerd Font";
        size = 12.5;
      };
      cursor.vi_mode_style.blinking = "On";
      keyboard.bindings = lib.optionals pkgs.stdenv.hostPlatform.isLinux [
        {
          key = "N";
          mods = "Shift|Control";
          action = "CreateNewWindow";
        }
        {
          key = "F11";
          action = "ToggleFullscreen";
        }
      ] ++ lib.optional pkgs.stdenv.hostPlatform.isDarwin {
        key = "Space";
        mods = "Control|Alt";
        action = "ToggleViMode";
      };

      env.term = "xterm-256color";
    };
  };
}
