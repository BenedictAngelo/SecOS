_: {
  stylix.targets = {
    # Avoid fetching GNOME Shell sources on non-GNOME systems (breaks on some remotes)
    gnome.enable = false;
    waybar.enable = false;
    rofi.enable = false;
    hyprland.enable = false;
    hyprlock.enable = false;
    noctalia.enable = false;
    niri.enable = false;
    qt = {
      enable = true;
      platform = "qtct";
    };
  };
}
