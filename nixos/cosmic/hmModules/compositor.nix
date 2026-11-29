{ cosmicLib, ... }:

let inherit (cosmicLib.cosmic) mkRON;
in

{
  wayland.desktopManager.cosmic.compositor = {
    autotile = true;
    autotile_behavior = mkRON "enum" "PerWorkspace";
    focus_follows_cursor = true;
    focus_follows_cursor_delay = 0;
    input_touchpad = mkRON "raw" /* ron */ ''
      (
          state: Enabled,
          scroll_config: Some((
              natural_scroll: Some(true),
          )),
          tap_config: Some((
              enabled: false,
          )),
      )
    '';
  };
}
