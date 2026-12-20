{
  pkgs,
  host,
  lib,
  ...
}:
let
  vars = import ../../hosts/${host}/variables.nix;
  inherit (vars) desktopChoice;

  shellPortals =
    if desktopChoice == "noctalia-hyprland" then
      with pkgs;
      [
        xdg-desktop-portal-hyprland
        xdg-desktop-portal-gtk
      ]
    else
      with pkgs;
      [
        xdg-desktop-portal-gtk
      ];

  shellConfigPkgs =
    if desktopChoice == "noctalia-hyprland" then
      with pkgs;
      [
        hyprland
      ]
    else
      with pkgs;
      [
        niri
      ];
in
{
  xdg = {
    enable = true;

    userDirs = {
      enable = true;
      createDirectories = true;
    };

    mime.enable = true;

    mimeApps = {
      enable = true;

      defaultApplications = lib.mkIf (vars ? mimeDefaultApps) vars.mimeDefaultApps;
    };

    portal = {
      enable = true;

      extraPortals = shellPortals;

      configPackages = shellConfigPkgs;
    };
  };
}
