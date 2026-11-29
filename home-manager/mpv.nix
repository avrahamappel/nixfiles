{ pkgs, pkgs-unstable, lib, ... }:

let scripts = lib.optional pkgs.stdenv.isLinux pkgs.mpvScripts.mpris;
in

{
  programs.mpv.enable = true;
  # Enable media controls on Linux
  # programs.mpv.scripts = scripts;

  # Use unstable mpv to get around broken rusty_v8 -> deno -> yt-dlp on stable
  programs.mpv.package = pkgs-unstable.mpv.override {
    inherit scripts;
  };

  # Apply graphics settings to mpv
  # See https://nixos.wiki/wiki/Accelerated_Video_Playback#MPV
  programs.mpv.config = lib.optionalAttrs pkgs.stdenv.isLinux {
    hwdec = "auto-safe";
    vo = "gpu";
    profile = "gpu-hq";
    gpu-context = "wayland";
  };
}
