{ lib, cosmicLib, options, ... }:

let inherit (cosmicLib.cosmic) mkRON;
in

{
  assertions = [
    # Check if autohide_behavior is supported yet
    {
      assertion =
        !((options.wayland.desktopManager.cosmic.panels.type.getSubOptions [ ])
          ? autohide_behavior);
      message = "Cosmic Manager now supports `autohide_behavior` in panels";
    }
  ];

  # Dock declaration
  wayland.desktopManager.cosmic.panels = [
    {
      name = "Dock";
      # autohide = mkRON "enum" "OnOverlap";
      # autohide_behavior = {
      #   wait_time = 0;
      #   transition_time = 0;
      #   handle_size = 4;
      #   unhide_delay = 0;
      # };
      margin = 4;
      plugins_center = mkRON "optional" [
        "com.system76.CosmicAppList"
        "com.system76.CosmicAppletMinimize"
      ];
      plugins_wings = mkRON "optional" (mkRON "tuple" [ [ ] [ ] ]);
    }
  ];

  # Favorite apps to show in the Dock
  wayland.desktopManager.cosmic.applets.app-list.settings.favorites = [
    "firefox-devedition"
    "alacritty"
    "com.system76.CosmicFiles"
    "Mailspring"
    "org.gnome.GTG.Devel"
  ];
}
