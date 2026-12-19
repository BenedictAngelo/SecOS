{
  lib,
  pkgs,
  config,
  ...
}: let
  themeFile = "${config.xdg.configHome}/kitty/themes/noctalia.conf";

  fallbackTheme = pkgs.writeText "kitty-noctalia-fallback.conf" ''
    foreground              #cdd6f4
    background              #1e1e2e
    selection_foreground    #1e1e2e
    selection_background    #f5e0dc

    cursor                  #f5e0dc
    cursor_text_color       #1e1e2e

    active_border_color     #b4befe
    inactive_border_color   #6c7086
    bell_border_color       #f9e2af

    active_tab_foreground   #11111b
    active_tab_background   #cba6f7
    inactive_tab_foreground #cdd6f4
    inactive_tab_background #181825
    tab_bar_background      #11111b

    color0  #45475a
    color1  #f38ba8
    color2  #a6e3a1
    color3  #f9e2af
    color4  #89b4fa
    color5  #f5c2e7
    color6  #94e2d5
    color7  #bac2de

    color8  #585b70
    color9  #f38ba8
    color10 #a6e3a1
    color11 #f9e2af
    color12 #89b4fa
    color13 #f5c2e7
    color14 #94e2d5
    color15 #a6adc8
  '';
in {
  programs.kitty = {
    enable = true;
    package = pkgs.kitty;

    font = {
      name = "JetBrainsMono Nerd Font Mono";
      size = 13;
    };

    settings = {
      scrollback_lines = 10000;

      window_padding_width = 6;

      initial_window_width = "110c";
      initial_window_height = "32c";

      confirm_os_window_close = 0;
      enable_audio_bell = false;

      cursor_shape = "beam";
      cursor_blink_interval = 0;

      mouse_hide_wait = 3;

      wheel_scroll_min_lines = 1;
      detect_urls = true;

      open_url_with_default = true;
    };

    shellIntegration = {
      mode = "enabled";
      enableBashIntegration = true;
      enableFishIntegration = true;
      enableZshIntegration = true;
    };

    keybindings = {
      "ctrl+shift+c" = "copy_to_clipboard";
      "ctrl+shift+v" = "paste_from_clipboard";

      "ctrl+shift+up" = "scroll_line_up";
      "ctrl+shift+down" = "scroll_line_down";
      "ctrl+shift+page_up" = "scroll_page_up";
      "ctrl+shift+page_down" = "scroll_page_down";

      "ctrl+shift+plus" = "change_font_size all +1.0";
      "ctrl+shift+minus" = "change_font_size all -1.0";
      "ctrl+shift+backspace" = "change_font_size all 0";
    };

    extraConfig = ''
      include ${themeFile}
    '';
  };

  home.activation.kittyThemeFallback = lib.hm.dag.entryAfter ["writeBoundary"] ''
    if [ ! -e "${themeFile}" ]; then
      run ${pkgs.coreutils}/bin/install \
        -D -m 0644 \
        "${fallbackTheme}" \
        "${themeFile}"
    fi
  '';
}
