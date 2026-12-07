{ lib, pkgs, config, ... }:

let
  cfg = config.cosmic;

in

{
  imports = [
    ./unstable.nix
  ];

  options.cosmic = {
    enable = lib.mkEnableOption "COSMIC desktop environment" // {
      default = true;
    };
  };

  config = lib.mkIf cfg.enable {
    services.displayManager.cosmic-greeter.enable = true;
    services.desktopManager.cosmic.enable = true;
    services.system76-scheduler.enable = true;

    # COSMIC is a little overeager to connect to bluetooth
    hardware.bluetooth.powerOnBoot = false;

    services.desktopManager.cosmic.showExcludedPkgsWarning = false;
    environment.cosmic.excludePackages = with pkgs; [
      orca # BH I don't need a screen reader
    ];

    home-manager.users.avraham = {
      imports = [ ./hmModules ];
    };
  };
}
