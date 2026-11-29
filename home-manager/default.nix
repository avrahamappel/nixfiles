{ pkgs, pkgs-unstable, ... }:

{
  imports = [
    ./copilot.nix
    ./firefox
    ./git.nix
    ./gtg
    ./hledger
    ./mail
    ./mpv.nix
    ./nvim
    ./passwords.nix
    ./qr.nix
    ./rust.nix
    ./ssh.nix
    ./terminal.nix
    ./zsh
  ];

  home = {
    # This value determines the Home Manager release that your
    # configuration is compatible with. This helps avoid breakage
    # when a new Home Manager release introduces backwards
    # incompatible changes.
    #
    # You can update Home Manager without changing this value. See
    # the Home Manager release notes for a list of state version
    # changes in each release.
    stateVersion = "24.05";
    enableNixpkgsReleaseCheck = true;

    # TODO move aliases here

    # Packages that should be installed to the user profile.
    # To search by name, run:
    # $ nix-env -qaP | grep wget
    packages = with pkgs; [
      # Fonts
      # ubuntu_font_family
      nerd-fonts.ubuntu-mono

      npins # Quick and easy pinned sources for Nix

      # Utilities
      ddgr # Query duckduckgo from command line
      dust # Intuitive disk usage
      file # Don't know why this isn't available by default
      gron # When I have no patience for JQ
      htmlq # jq for html/xml
      sc-im # spreadsheet cli
      toastify # Send ad-hoc notifications
      yq # jq for yaml/toml

      # Media
      ffmpeg
      imagemagick
      # Use unstable yt-dlp to get around broken rusty_v8 -> deno on stable
      pkgs-unstable.yt-dlp
    ];
  };

  # Home Manager documentation
  manual.manpages.enable = true;

  # Nix settings
  nix = {
    settings = {
      # Docs: https://nixos.org/manual/nix/unstable/command-ref/conf-file.html
      experimental-features = [ "nix-command" "flakes" ];
    };

    # Include local access-tokens
    extraOptions = ''
      !include access-tokens.conf
    '';
  };

  # Enable font discovery
  fonts.fontconfig.enable = true;

  programs = {
    # Let Home Manager install and manage itself.
    home-manager.enable = true;

    # Use nix-direnv to automatically load nix shells
    direnv = {
      enable = true;
      nix-direnv.enable = true;
    };

    # This helps getting apps to show up on some systems
    # as it generates .profile
    bash.enable = true;

    # Other stuff
    fd.enable = true;

    jq = {
      enable = true;
      colors = {
        # Reset to jq's default colors
        null = "0;90";
        false = "0;39";
        true = "0;39";
        numbers = "0;39";
        strings = "0;32";
        arrays = "1;39";
        objects = "1;39";
        objectKeys = "1;34";
      };
    };

    ripgrep.enable = true;

    tealdeer = {
      enable = true;
      settings = {
        updates = {
          auto_update = true;
        };
      };
    };
  };

  # XDG autostart
  xdg.autostart = {
    enable = pkgs.stdenv.isLinux;
    readOnly = true;
  };
}
