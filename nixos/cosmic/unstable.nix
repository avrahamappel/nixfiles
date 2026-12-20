{ lib, pkgs-unstable, modulesPath, ... }:

let
  # Parse nixpkgs-unstable manually from flake.lock so we can use it in imports
  nixpkgs-unstable-flake = (builtins.fromJSON
    (builtins.readFile ../../flake.lock)).nodes.nixpkgs-unstable.locked;
  nixpkgs-unstable = fetchTree {
    inherit (nixpkgs-unstable-flake) type url rev narHash lastModified;
  };
in

{
  # Swap in the unstable version of the cosmic module
  disabledModules = [ "${modulesPath}/services/desktop-managers/cosmic.nix" ];
  imports = [ "${nixpkgs-unstable}/nixos/modules/services/desktop-managers/cosmic.nix" ];

  config = {
    # Overlay unstable cosmic packages
    nixpkgs.overlays = [
      (final: prev:
        let
          cosmicPkgNames = [
            "cosmic-applets"
            "cosmic-app-library"
            "cosmic-bg"
            "cosmic-comp"
            "cosmic-edit"
            "cosmic-ext-applet-sysinfo"
            "cosmic-ext-applet-weather"
            "cosmic-files"
            "cosmic-greeter"
            "cosmic-icons"
            "cosmic-idle"
            "cosmic-initial-setup"
            "cosmic-launcher"
            "cosmic-monitor"
            "cosmic-notifications"
            "cosmic-osd"
            "cosmic-osk"
            "cosmic-panel"
            "cosmic-player"
            "cosmic-protocols"
            "cosmic-randr"
            "cosmic-reader"
            "cosmic-screenshot"
            "cosmic-session"
            "cosmic-settings"
            "cosmic-settings-daemon"
            "cosmic-sound-theme"
            "cosmic-store"
            "cosmic-term"
            "cosmic-theme-bundles"
            "cosmic-viewer"
            "cosmic-wallpapers"
            "cosmic-workspaces-epoch"
            "pop-launcher"
            "xdg-desktop-portal-cosmic"
          ];
        in

        lib.genAttrs cosmicPkgNames (name: pkgs-unstable.${name})
      )
    ];
  };
}
