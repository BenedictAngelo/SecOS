{
  pkgs,
  lib,
  ...
}: {
  programs.wezterm = {
    enable = true;
    package = pkgs.wezterm;

    enableBashIntegration = true;
    enableZshIntegration = true;

    colorSchemes."Catppuccin Mocha" = {
      background = "#1e1e2e";
      foreground = "#cdd6f4";

      cursor_bg = "#f5e0dc";
      cursor_border = "#f5e0dc";
      cursor_fg = "#1e1e2e";

      selection_bg = "#45475a";
      selection_fg = "#cdd6f4";

      ansi = [
        "#45475a"
        "#f38ba8"
        "#a6e3a1"
        "#f9e2af"
        "#89b4fa"
        "#f5c2e7"
        "#94e2d5"
        "#bac2de"
      ];

      brights = [
        "#585b70"
        "#f38ba8"
        "#a6e3a1"
        "#f9e2af"
        "#89b4fa"
        "#f5c2e7"
        "#94e2d5"
        "#a6adc8"
      ];
    };

    settings = {
      # Font
      font = lib.generators.mkLuaInline ''
        wezterm.font("JetBrainsMono Nerd Font Mono", {
          weight = "Regular",
          italic = false,
        })
      '';

      font_size = 13;

      # Terminal
      term = "xterm-256color";

      # Window
      initial_cols = 110;
      initial_rows = 32;

      window_padding = {
        left = 6;
        right = 6;
        top = 6;
        bottom = 6;
      };

      window_background_opacity = 1.0;

      # Cursor
      default_cursor_style = "SteadyBar";
      cursor_blink_rate = 0;

      # Scrollback
      scrollback_lines = 10000;

      # Tabs
      use_fancy_tab_bar = true;
      hide_tab_bar_if_only_one_tab = false;

      # Performance
      max_fps = 144;
      animation_fps = 30;

      # Keys
      keys = [
        # Tab management
        {
          key = "t";
          mods = "ALT";
          action = lib.generators.mkLuaInline ''wezterm.action.SpawnTab("CurrentPaneDomain")'';
        }
        {
          key = "w";
          mods = "ALT";
          action = lib.generators.mkLuaInline "wezterm.action.CloseCurrentTab({ confirm = false })";
        }
        {
          key = "n";
          mods = "ALT";
          action = lib.generators.mkLuaInline "wezterm.action.ActivateTabRelative(1)";
        }
        {
          key = "p";
          mods = "ALT";
          action = lib.generators.mkLuaInline "wezterm.action.ActivateTabRelative(-1)";
        }

        # Pane management
        {
          key = "v";
          mods = "ALT";
          action = lib.generators.mkLuaInline ''wezterm.action.SplitVertical({ domain = "CurrentPaneDomain" })'';
        }
        {
          key = "h";
          mods = "ALT";
          action = lib.generators.mkLuaInline ''wezterm.action.SplitHorizontal({ domain = "CurrentPaneDomain" })'';
        }
        {
          key = "q";
          mods = "ALT";
          action = lib.generators.mkLuaInline "wezterm.action.CloseCurrentPane({ confirm = false })";
        }

        # Pane navigation
        {
          key = "LeftArrow";
          mods = "ALT";
          action = lib.generators.mkLuaInline ''wezterm.action.ActivatePaneDirection("Left")'';
        }
        {
          key = "RightArrow";
          mods = "ALT";
          action = lib.generators.mkLuaInline ''wezterm.action.ActivatePaneDirection("Right")'';
        }
        {
          key = "UpArrow";
          mods = "ALT";
          action = lib.generators.mkLuaInline ''wezterm.action.ActivatePaneDirection("Up")'';
        }
        {
          key = "DownArrow";
          mods = "ALT";
          action = lib.generators.mkLuaInline ''wezterm.action.ActivatePaneDirection("Down")'';
        }
      ];
    };

    # Select Noctalia's generated theme when available.
    # Otherwise, use the Home Manager-managed Catppuccin fallback.
    extraConfig = ''
      local config_dir = os.getenv("XDG_CONFIG_HOME")
        or (os.getenv("HOME") .. "/.config")

      local theme_file = io.open(
        config_dir .. "/wezterm/colors/Noctalia.toml",
        "r"
      )

      local noctalia_available = theme_file ~= nil

      if theme_file then
        theme_file:close()
      end

      return {
        color_scheme = noctalia_available
          and "Noctalia"
          or "Catppuccin Mocha",
      }
    '';
  };
}
