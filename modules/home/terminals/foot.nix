{
  lib,
  pkgs,
  config,
  ...
}:

let
  footHome = "${config.xdg.configHome}/foot";
  noctaliaTheme = "${footHome}/themes/noctalia";
  activeTheme = "${footHome}/theme.conf";

  catppuccinTheme = pkgs.writeText "foot-catppuccin-mocha.conf" ''
    [colors-dark]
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
    cursor=1e1e2e cdd6f4
    alpha=1.0
  '';
in
{
  programs.foot = {
    enable = true;
    package = pkgs.foot;

    settings = {
      main = {
        term = "foot";

        # Primary font + emoji fallback.
        font = "JetBrainsMono Nerd Font Mono:size=12, Noto Color Emoji:size=12";

        dpi-aware = "no";
        initial-window-size-chars = "110x32";
        resize-keep-grid = "yes";
        resize-delay-ms = 100;
        pad = "8x8";
        bold-text-in-bright = "no";
        selection-target = "clipboard";

        include = activeTheme;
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
        lines = 100000;
        multiplier = 3;
      };

      key-bindings = {
        clipboard-copy = "Control+Shift+c";
        clipboard-paste = "Control+Shift+v";

        scrollback-up-half-page = "Alt+k";
        scrollback-down-half-page = "Alt+j";
        scrollback-up-page = "Alt+Shift+k";
        scrollback-down-page = "Alt+Shift+j";

        font-increase = "Control+plus Control+equal Control+KP_Add";
        font-decrease = "Control+minus Control+KP_Subtract";
        font-reset = "Control+0 Control+KP_0";

        search-start = "Control+Shift+f";
        spawn-terminal = "Control+Shift+n";
        show-urls-launch = "Control+Shift+o";

        fullscreen = "Control+Shift+Return";
        minimize = "Control+Shift+m";
        quit = "Control+Shift+q";
      };

      tweak = {
        sixel = "yes";
      };
    };
  };

  home.activation.footThemeSelector = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    run ${pkgs.coreutils}/bin/mkdir -p "${footHome}"

    if [ -f "${noctaliaTheme}" ]; then
      run ${pkgs.coreutils}/bin/ln -sfn \
        "${noctaliaTheme}" \
        "${activeTheme}"

      echo "Foot: Using Noctalia theme"
    else
      run ${pkgs.coreutils}/bin/ln -sfn \
        "${catppuccinTheme}" \
        "${activeTheme}"

      echo "Foot: Using Catppuccin Mocha fallback"
    fi
  '';

  home.packages = with pkgs; [
    chafa
    noto-fonts-color-emoji
  ];
}
