{ lib, pkgs, config, ... }:

let
  cfg = config.cosmic;

in

{
  imports = [
    ./unstable.nix
  ];

  options.cosmic = with lib.types; {
    enable = lib.mkEnableOption "COSMIC desktop environment" // {
      default = true;
    };

    manualLocation = {
      enable = lib.mkEnableOption "Enable setting manual location (e.g. for weather)";
      latitude = lib.mkOption { type = oneOf [ float str ]; };
      longitude = lib.mkOption { type = oneOf [ float str ]; };
    };
  };

  config = lib.mkIf cfg.enable {
    services.displayManager.cosmic-greeter.enable = true;
    services.desktopManager.cosmic.enable = true;
    services.system76-scheduler.enable = true;

    # COSMIC is a little overeager to connect to bluetooth
    hardware.bluetooth.powerOnBoot = false;

    # Set GStreamer variable so cosmic-player works
    environment.sessionVariables.GST_PLUGIN_SYSTEM_PATH_1_0 =
      lib.makeSearchPath "lib/gstreamer-1.0" (with pkgs.gst_all_1; [
        gstreamer.out
        gst-plugins-base
        gst-plugins-good
        gst-plugins-bad
        gst-plugins-ugly
        gst-libav
        gst-vaapi
      ]);

    services.desktopManager.cosmic.showExcludedPkgsWarning = false;
    environment.cosmic.excludePackages = with pkgs; [
      orca # BH I don't need a screen reader
    ];

    # Remove libgnomekbd from gnome-settings-daemon, as it breaks
    # keyboard input in Firefox in COSMIC
    nixpkgs.overlays = [
      (final: prev: {
        gnome-settings-daemon = prev.gnome-settings-daemon.overrideAttrs
          (prevAttrs:
            assert lib.assertMsg
              (lib.elem prev.libgnomekbd prev.gnome-settings-daemon.buildInputs)
              "Upstream has already removed libgnomekbd from gnome-settings-daemon";

            {
              buildInputs = (lib.remove prev.libgnomekbd prevAttrs.buildInputs)
                # Need to specify some deps manually now
                ++ (with prev; [ cups fontconfig libx11 libxfixes ]);
            });
      })
    ];

    home-manager.users.avraham = {
      imports = [ ./hmModules ];
    };
  };
}
