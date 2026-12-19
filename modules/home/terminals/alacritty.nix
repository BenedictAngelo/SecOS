{
  lib,
  pkgs,
  config,
  ...
}: let
  themeFile = "${config.xdg.configHome}/alacritty/themes/noctalia.toml";

  fallbackTheme = pkgs.writeText "alacritty-noctalia-fallback.toml" ''
    [colors.primary]
    background = "#1e1e2e"
    foreground = "#cdd6f4"

    [colors.cursor]
    text = "#1e1e2e"
    cursor = "#f5e0dc"

    [colors.selection]
    text = "#1e1e2e"
    background = "#f5e0dc"

    [colors.normal]
    black = "#45475a"
    red = "#f38ba8"
    green = "#a6e3a1"
    yellow = "#f9e2af"
    blue = "#89b4fa"
    magenta = "#f5c2e7"
    cyan = "#94e2d5"
    white = "#bac2de"

    [colors.bright]
    black = "#585b70"
    red = "#f38ba8"
    green = "#a6e3a1"
    yellow = "#f9e2af"
    blue = "#89b4fa"
    magenta = "#f5c2e7"
    cyan = "#94e2d5"
    white = "#a6adc8"
  '';
in {
  programs.alacritty = {
    enable = true;

    settings = {
      general.import = [themeFile];

      window = {
        dimensions = {
          columns = 110;
          lines = 32;
        };

        padding = {
          x = 6;
          y = 6;
        };

        dynamic_padding = true;
        opacity = 1.0;
      };

      font = {
        normal.family = "JetBrainsMono Nerd Font Mono";
        bold.family = "JetBrainsMono Nerd Font Mono";
        italic.family = "JetBrainsMono Nerd Font Mono";
        bold_italic.family = "JetBrainsMono Nerd Font Mono";
        size = 13;
      };

      cursor.style = {
        shape = "Beam";
        blinking = "Off";
      };

      scrolling = {
        history = 10000;
        multiplier = 3;
      };

      mouse.hide_when_typing = true;

      selection.save_to_clipboard = true;

      bell.duration = 0;

      keyboard.bindings = [
        {
          key = "C";
          mods = "Control|Shift";
          action = "Copy";
        }
        {
          key = "V";
          mods = "Control|Shift";
          action = "Paste";
        }
        {
          key = "Equals";
          mods = "Control|Shift";
          action = "IncreaseFontSize";
        }
        {
          key = "Minus";
          mods = "Control|Shift";
          action = "DecreaseFontSize";
        }
        {
          key = "Key0";
          mods = "Control|Shift";
          action = "ResetFontSize";
        }
      ];
    };
  };

  home.activation.alacrittyThemeFallback = lib.hm.dag.entryAfter ["writeBoundary"] ''
    if [ ! -e "${themeFile}" ]; then
      run ${pkgs.coreutils}/bin/install \
        -D -m 0644 \
        "${fallbackTheme}" \
        "${themeFile}"
    fi
  '';
}
