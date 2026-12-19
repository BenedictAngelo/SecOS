{
  lib,
  pkgs,
  config,
  ...
}: let
  themeFile = "${config.xdg.configHome}/foot/themes/noctalia";

  fallbackTheme = pkgs.writeText "foot-noctalia-fallback" ''
    [colors]
    background=1e1e2e
    foreground=cdd6f4

    regular0=45475a
    regular1=f38ba8
    regular2=a6e3a1
    regular3=f9e2af
    regular4=89b4fa
    regular5=f5c2e7
    regular6=94e2d5
    regular7=bac2de

    bright0=585b70
    bright1=f38ba8
    bright2=a6e3a1
    bright3=f9e2af
    bright4=89b4fa
    bright5=f5c2e7
    bright6=94e2d5
    bright7=a6adc8

    selection-background=45475a
    selection-foreground=cdd6f4
    cursor=1e1e2e f5e0dc
  '';
in {
  programs.foot = {
    enable = true;
    package = pkgs.foot;

    settings = {
      main = {
        term = "xterm-256color";
        font = "JetBrainsMono Nerd Font Mono:size=13, Noto Color Emoji:size=13";
        dpi-aware = "no";
        initial-window-size-chars = "110x32";
        resize-keep-grid = "yes";
        pad = "6x6";
        selection-target = "clipboard";
        include = themeFile;
      };

      cursor = {
        style = "beam";
        beam-thickness = 1.5;
        blink = "no";
      };

      mouse = {
        hide-when-typing = "yes";
        alternate-scroll-mode = "yes";
      };

      scrollback = {
        lines = 10000;
        multiplier = 3;
      };

      key-bindings = {
        clipboard-copy = "Control+Shift+c";
        clipboard-paste = "Control+Shift+v";

        scrollback-up-half-page = "Alt+k";
        scrollback-down-half-page = "Alt+j";
        scrollback-up-page = "Alt+Shift+k";
        scrollback-down-page = "Alt+Shift+j";

        search-start = "Control+Shift+f";
        spawn-terminal = "Control+Shift+n";
        show-urls-launch = "Control+Shift+o";

        font-increase = "Control+plus Control+equal";
        font-decrease = "Control+minus";
        font-reset = "Control+0";

        fullscreen = "Control+Shift+Return";
        quit = "Control+Shift+q";
      };

      tweak.sixel = "yes";
    };
  };

  home.activation.footThemeFallback = lib.hm.dag.entryAfter ["writeBoundary"] ''
    if [ ! -e "${themeFile}" ]; then
      run ${pkgs.coreutils}/bin/install \
        -D -m 0644 \
        "${fallbackTheme}" \
        "${themeFile}"
    fi
  '';

  home.packages = with pkgs; [
    chafa
    noto-fonts-color-emoji
  ];
}
