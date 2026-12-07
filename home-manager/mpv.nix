{ pkgs, lib, ... }:

let
  scripts = lib.optional pkgs.stdenv.hostPlatform.isLinux
    pkgs.mpvScripts.mpris;
in

{
  programs.mpv.enable = true;
  # Enable media controls on Linux
  programs.mpv.scripts = scripts;

  # Apply graphics settings to mpv
  # See https://nixos.wiki/wiki/Accelerated_Video_Playback#MPV
  programs.mpv.config = lib.optionalAttrs pkgs.stdenv.hostPlatform.isLinux {
    hwdec = "auto-safe";
    vo = "gpu";
    profile = "gpu-hq";
    gpu-context = "wayland";
  };
}
