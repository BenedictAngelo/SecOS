{...}: {
  imports = [
    ./common.nix
  ];

  wayland.windowManager.hyprland.extraLuaFiles.noctalia = {
    content = ''
      -- Noctalia panels
      hl.bind("SUPER + S", hl.dsp.exec_cmd("noctalia msg panel-toggle control-center"))
      hl.bind("SUPER + N", hl.dsp.exec_cmd("noctalia msg panel-toggle notifications"))
      hl.bind("SUPER + SHIFT + N", hl.dsp.exec_cmd("noctalia msg settings-toggle"))
      hl.bind("SUPER + SPACE", hl.dsp.exec_cmd("noctalia msg panel-toggle launcher"))

      -- Audio
      hl.bind("XF86AudioMute", hl.dsp.exec_cmd("noctalia msg volume-mute"))
      hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("noctalia msg volume-up"), {
        repeating = true,
      })
      hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("noctalia msg volume-down"), {
        repeating = true,
      })

      -- Brightness
      hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("noctalia msg brightness-up"), {
        repeating = true,
      })
      hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("noctalia msg brightness-down"), {
        repeating = true,
      })

      -- Screenshots
      hl.bind("Print", hl.dsp.exec_cmd("noctalia msg screenshot-region"))
      hl.bind("CTRL + Print", hl.dsp.exec_cmd("noctalia msg screenshot-fullscreen"))
      hl.bind("SHIFT + Print", hl.dsp.exec_cmd("noctalia msg screenshot-fullscreen pick"))
      hl.bind("CTRL + SHIFT + Print", hl.dsp.exec_cmd("noctalia msg screenshot-fullscreen all"))
    '';
  };
}
