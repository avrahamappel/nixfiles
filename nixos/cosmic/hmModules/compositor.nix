{ cosmicLib, ... }:

let inherit (cosmicLib.cosmic) mkRON;
in

{
  wayland.desktopManager.cosmic.compositor = {
    autotile = true;
    autotile_behavior = mkRON "enum" "PerWorkspace";
    focus_follows_cursor = true;
    focus_follows_cursor_delay = 0;
  };
}
