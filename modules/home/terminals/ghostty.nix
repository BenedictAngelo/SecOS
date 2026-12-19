{
  lib,
  pkgs,
  config,
  ...
}: let
  themeFile = "${config.xdg.configHome}/ghostty/themes/noctalia";

  shaderFile = pkgs.fetchurl {
    url = "https://github.com/sahaj-b/ghostty-cursor-shaders/raw/88c27a55b2e970eec19c21ef858a1a5bea489a1d/cursor_warp.glsl";
    sha256 = "sha256-9ZlLcNu5cH0Ibc7qrS+lfrY4neesQm/5FdTCNa85G+s=";
  };

  fallbackTheme = pkgs.writeText "ghostty-noctalia-fallback" ''
    background = 1e1e2e
    foreground = cdd6f4
    cursor-color = f5e0dc
    cursor-text = 1e1e2e

    selection-background = 45475a
    selection-foreground = cdd6f4

    palette = 0=#45475a
    palette = 1=#f38ba8
    palette = 2=#a6e3a1
    palette = 3=#f9e2af
    palette = 4=#89b4fa
    palette = 5=#f5c2e7
    palette = 6=#94e2d5
    palette = 7=#bac2de
    palette = 8=#585b70
    palette = 9=#f38ba8
    palette = 10=#a6e3a1
    palette = 11=#f9e2af
    palette = 12=#89b4fa
    palette = 13=#f5c2e7
    palette = 14=#94e2d5
    palette = 15=#a6adc8
  '';
in {
  programs.ghostty = {
    enable = true;
    package = pkgs.ghostty;

    enableBashIntegration = true;
    enableFishIntegration = true;
    enableZshIntegration = true;

    settings = {
      theme = "noctalia";

      font-family = "JetBrainsMono Nerd Font Mono";
      font-size = 13;
      adjust-cell-height = "10%";

      term = "xterm-256color";

      window-width = 110;
      window-height = 32;
      window-padding-x = 6;
      window-padding-y = 6;

      background-opacity = 1.0;

      cursor-style = "bar";
      cursor-style-blink = false;

      mouse-hide-while-typing = true;

      scrollback-limit = 10000;

      confirm-close-surface = false;
      resize-overlay = "never";

      shell-integration = "detect";
      shell-integration-features = "cursor,sudo";

      custom-shader = shaderFile;
      custom-shader-animation = "always";

      keybind = [
        "ctrl+shift+c=copy_to_clipboard"
        "ctrl+shift+v=paste_from_clipboard"

        "ctrl+shift+plus=increase_font_size:1"
        "ctrl+shift+minus=decrease_font_size:1"
        "ctrl+shift+zero=reset_font_size"
      ];
    };
  };

  home.activation.ghosttyThemeFallback = lib.hm.dag.entryAfter ["writeBoundary"] ''
    if [ ! -e "${themeFile}" ]; then
      run ${pkgs.coreutils}/bin/install \
        -D -m 0644 \
        "${fallbackTheme}" \
        "${themeFile}"
    fi
  '';
}
