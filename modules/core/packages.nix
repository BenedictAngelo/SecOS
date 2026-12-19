# System-wide programs and packages. Compositor and feature-specific packages
# are driven by `barChoice` and `geminiEnable` in hosts/<host>/variables.nix.
{
  pkgs,
  lib,
  host,
  ...
}: let
  vars = import ../../hosts/${host}/variables.nix;

  inherit (vars) barChoice geminiEnable;

  # ---------------------------------------------------------------------------
  # Feature flags derived from barChoice
  # ---------------------------------------------------------------------------
  isHyprland = lib.elem barChoice [
    "hyprland"
    "noctalia-hyprland"
  ];
  isNoctalia = lib.elem barChoice [
    "noctalia-niri"
    "noctalia-hyprland"
  ];
  isNiriWithSatellite = lib.elem barChoice [
    "niri"
    "noctalia-niri"
  ];

  # ---------------------------------------------------------------------------
  # Compositor (Hyprland, otherwise Niri)
  # ---------------------------------------------------------------------------
  compositorPrograms =
    if isHyprland
    then {
      hyprland = {
        enable = true;
        withUWSM = false;
      };
      hyprlock.enable = true;
    }
    else {
      niri.enable = true;
    };

  xwaylandPkg =
    if isNiriWithSatellite
    then pkgs.xwayland-satellite
    else pkgs.xwayland;

  # ---------------------------------------------------------------------------
  # Optional package sets (only added when their feature is active)
  # ---------------------------------------------------------------------------
  noctaliaPkgs = with pkgs; [
    app2unit
    gpu-screen-recorder
    matugen
  ];

  hyprlandPkgs = with pkgs; [
    awww
    nwg-displays
    nwg-dock-hyprland
    nwg-drawer
    nwg-menu
    uwsm
    waybar
    waypaper
  ];

  geminiPkgs = [pkgs.amfora];
in {
  programs =
    {
      neovim = {
        enable = true;
        defaultEditor = true;
      };

      firefox.enable = false;

      dconf.enable = true;
      seahorse.enable = true;

      fuse.userAllowOther = true;
      mtr.enable = true;

      gnupg.agent = {
        enable = true;
        enableSSHSupport = true;
      };
    }
    // compositorPrograms;

  nixpkgs.config = {
    allowUnfree = true;
    permittedInsecurePackages = [
      "openssl-1.1.1w"
    ];
  };

  documentation = {
    dev.enable = true;
    man.cache.enable = true;
  };

  environment.systemPackages =
    (with pkgs; [
      # Nix tooling
      alejandra
      home-manager
      nixfmt

      # Secrets
      age
      sops

      # Command-line utilities
      duf
      eza
      killall
      mdcat
      ncdu
      pandoc
      ripgrep
      socat
      sqlite
      wget
      man-pages
      man-pages-posix

      # Archives
      unrar
      unzip

      # Hardware and diagnostics
      brightnessctl
      inxi
      libdisplay-info
      lm_sensors
      mesa-demos
      pciutils
      upower
      usbutils
      v4l-utils

      # Desktop helpers
      cliphist
      libnotify
      pavucontrol
      playerctl
      tuigreet

      # Applications
      file-roller
      gearlever
      gimp
      libreoffice
      #onlyoffice-desktopeditors

      # Media
      ffmpeg

      # Runtimes and libraries
      appimage-run
      icu
      openssl
      python3

      # Fun
      cmatrix
    ])
    ++ [xwaylandPkg]
    ++ lib.optionals isNoctalia noctaliaPkgs
    ++ lib.optionals isHyprland hyprlandPkgs
    ++ lib.optionals geminiEnable geminiPkgs;
}
