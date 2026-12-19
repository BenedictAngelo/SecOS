{config, ...}: {
  imports = [
    ./common.nix
  ];

  wayland.windowManager.niri.settings.binds = {
    # Panels
    "Mod+S".spawn-sh = "noctalia msg panel-toggle control-center";
    "Mod+N".spawn-sh = "noctalia msg panel-toggle notifications";
    "Mod+Shift+N".spawn-sh = "noctalia msg settings-toggle";
    "Mod+Space".spawn-sh = "noctalia msg panel-toggle launcher";

    # Audio
    "XF86AudioRaiseVolume".spawn-sh = "noctalia msg volume-up";
    "XF86AudioLowerVolume".spawn-sh = "noctalia msg volume-down";
    "XF86AudioMute".spawn-sh = "noctalia msg volume-mute";

    # Brightness
    "XF86MonBrightnessUp".spawn-sh = "noctalia msg brightness-up";
    "XF86MonBrightnessDown".spawn-sh = "noctalia msg brightness-down";

    # Screenshots
    "Print".spawn-sh = "noctalia msg screenshot-region";
    "Ctrl+Print".spawn-sh = "noctalia msg screenshot-fullscreen";
    "Shift+Print".spawn-sh = "noctalia msg screenshot-fullscreen pick";
    "Ctrl+Shift+Print".spawn-sh = "noctalia msg screenshot-fullscreen all";
    # Optional Noctalia-generated Niri configuration.
    wayland.windowManager.niri.extraConfig = ''
      include optional=true "${config.xdg.configHome}/niri/noctalia.kdl"
    '';
  };
}
