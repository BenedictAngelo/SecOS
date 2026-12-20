{
  pkgs,
  lib,
  wallpaperDir,
  variablePath,
  ...
}:
let
  vars = import variablePath;

  hyprlandMonitorSettings =
    vars.hyprlandMonitorSettings or [
      {
        output = "";
        mode = "preferred";
        position = "auto";
        scale = 1;
      }
    ];

  keyboardLayout = vars.keyboardLayout or "us";
  keyboardVariant = vars.keyboardVariant or "";

  # Treat only known US-based variants as implying layout = "us".
  usVariants = [
    "dvorak"
    "colemak"
    "workman"
    "intl"
    "us-intl"
    "altgr-intl"
  ];

  normalizeUSVariant = v: if v == "us-intl" then "intl" else v;

  layoutFromLayout = if builtins.elem keyboardLayout usVariants then "us" else keyboardLayout;

  variantFromLayout =
    if builtins.elem keyboardLayout usVariants then normalizeUSVariant keyboardLayout else "";

  layoutFromVariant = if builtins.elem keyboardVariant usVariants then "us" else layoutFromLayout;

  variantFinal =
    if builtins.elem keyboardVariant usVariants then
      normalizeUSVariant keyboardVariant
    else if variantFromLayout != "" then
      variantFromLayout
    else
      keyboardVariant;

  hyprKbLayout = layoutFromVariant;
  hyprKbVariant = variantFinal;

  # Convert monitor attribute sets into hl.monitor(...) calls.
  monitorRules = map (monitor: {
    _args = [ monitor ];
  }) hyprlandMonitorSettings;
in
{
  home.packages = with pkgs; [
    grim
    slurp
    wl-clipboard
    swappy
    ydotool
    hyprpolkitagent
    hyprshot
    hyprshutdown
    hyprpicker
  ];

  systemd.user.targets.hyprland-session.Unit.Wants = [
    "xdg-desktop-autostart.target"
  ];

  # Place files inside the home directory.
  home.file = {
    "Pictures/Wallpapers" = {
      source = wallpaperDir;
      recursive = true;
    };
  };

  wayland.windowManager.hyprland = {
    enable = true;
    configType = "lua";
    package = pkgs.hyprland;

    systemd = {
      enable = true;
      enableXdgAutostart = true;
      variables = [ "--all" ];
    };

    xwayland.enable = true;

    settings = {
      # Monitor rules become hl.monitor({...}).
      monitor = monitorRules;

      # General Hyprland configuration becomes hl.config({...}).
      config = {
        input = {
          kb_layout = hyprKbLayout;

          kb_options = "grp:alt_caps_toggle,caps:super";

          numlock_by_default = true;
          repeat_delay = 300;
          follow_mouse = 1;
          float_switch_override_focus = 0;
          sensitivity = 0;

          touchpad = {
            natural_scroll = true;
            disable_while_typing = true;
            scroll_factor = 0.8;
          };
        }
        // lib.optionalAttrs (hyprKbVariant != "") {
          kb_variant = hyprKbVariant;
        };

        gestures = {
          gesture = [
            "3, horizontal, workspace"
          ];
          workspace_swipe_distance = 500;
          workspace_swipe_invert = true;
          workspace_swipe_min_speed_to_force = 30;
          workspace_swipe_cancel_ratio = 0.5;
          workspace_swipe_create_new = true;
          workspace_swipe_forever = true;
        };

        scrolling = {
          column_width = 0.80;
          fullscreen_on_one_column = true;
          direction = "right";
          follow_focus = true;
        };

        monocle = { };

        general = {
          layout = "dwindle";
          gaps_in = 4;
          gaps_out = 4;
          border_size = 2;
          resize_on_border = true;

          "col.active_border" = "rgb(7fc8ff)";
          "col.inactive_border" = "rgb(505050)";
        };

        decoration = {
          rounding = 6;
          active_opacity = 0.92;
          inactive_opacity = 0.78;

          blur = {
            enabled = true;
            size = 4;
            passes = 4;
            noise = 0.04;
            xray = true;
            new_optimizations = true;
          };

          shadow = {
            enabled = true;
            range = 25;
            render_power = 3;
            offset = "0 5";
            color = "rgba(00000066)";
          };
        };

        layers = {
          layers_hog_keyboard_focus = true;
        };

        misc = {
          initial_workspace_tracking = 0;
          mouse_move_enables_dpms = true;
          key_press_enables_dpms = true;
          disable_hyprland_logo = true;
          disable_splash_rendering = true;
          enable_swallow = false;

          # Variable Frame Rate is no longer supported.
          vrr = 2;

          # Application Not Responding settings.
          enable_anr_dialog = true;
          anr_missed_pings = 15;
        };

        dwindle = {
          preserve_split = true;
          smart_resizing = true;
          use_active_for_splits = true;
          smart_split = false;
          default_split_ratio = 1.0;
          split_bias = 0;
          precise_mouse_move = false;
          # special_scale_factor = 0.8;
        };

        ecosystem = {
          no_donation_nag = true;
          no_update_news = false;
        };

        cursor = {
          sync_gsettings_theme = true;
          no_hardware_cursors = 2;
          enable_hyprcursor = false;
          warp_on_change_workspace = 2;
          no_warps = true;
        };

        render = {
          direct_scanout = 0;
        };

        master = {
          new_status = "slave";
          new_on_top = false;
          new_on_active = "none";
          orientation = "left";
          mfact = 0.55;
          slave_count_for_center_master = 2;
          center_master_fallback = "left";
          smart_resizing = true;
          drop_at_cursor = true;
          always_keep_position = false;
        };

        xwayland = {
          force_zero_scaling = true;
        };
      };
    };
    # Keybinds are defined in a separate Lua file for better organization.
    extraLuaFiles.keybinds.content =
      let
        whatbrowser = if vars.browser == null then "zen-browser" else vars.browser;

        terminalCommand =
          command:
          lib.escapeShellArgs [
            vars.terminalChoice
            "-e"
            vars.shellChoice
            "-c"
            command
          ];

        luaString = builtins.toJSON;
      in
      ''
        -- ==========================================
        -- Applications
        -- ==========================================

        hl.bind("SUPER + RETURN",
          hl.dsp.exec_cmd(${luaString vars.terminalChoice}))

        hl.bind("SUPER + B",
          hl.dsp.exec_cmd(${luaString (lib.escapeShellArgs [ whatbrowser ])}))

        hl.bind("SUPER + E",
          hl.dsp.exec_cmd(${luaString (terminalCommand "yazi")}))

        hl.bind("SUPER + C",
          hl.dsp.exec_cmd(${luaString (terminalCommand "nvim")}))

        hl.bind("SUPER + SHIFT + C",
          hl.dsp.exec_cmd("zeditor"))

        hl.bind("SUPER + SHIFT + E",
          hl.dsp.exec_cmd("thunar"))


        -- ==========================================
        -- Focus
        -- ==========================================

        hl.bind("SUPER + H",
          hl.dsp.focus({ direction = "left" }))

        hl.bind("SUPER + L",
          hl.dsp.focus({ direction = "right" }))

        hl.bind("SUPER + J",
          hl.dsp.focus({ direction = "down" }))

        hl.bind("SUPER + K",
          hl.dsp.focus({ direction = "up" }))

        hl.bind("SUPER + LEFT",
          hl.dsp.focus({ direction = "left" }))

        hl.bind("SUPER + RIGHT",
          hl.dsp.focus({ direction = "right" }))

        hl.bind("SUPER + DOWN",
          hl.dsp.focus({ direction = "down" }))

        hl.bind("SUPER + UP",
          hl.dsp.focus({ direction = "up" }))


        -- ==========================================
        -- Move windows
        -- ==========================================

        hl.bind("SUPER + SHIFT + H",
          hl.dsp.window.move({ direction = "left" }))

        hl.bind("SUPER + SHIFT + L",
          hl.dsp.window.move({ direction = "right" }))

        hl.bind("SUPER + SHIFT + J",
          hl.dsp.window.move({ direction = "down" }))

        hl.bind("SUPER + SHIFT + K",
          hl.dsp.window.move({ direction = "up" }))


        -- ==========================================
        -- Window management
        -- ==========================================

        hl.bind("SUPER + Q",
          hl.dsp.window.close())

        hl.bind("SUPER + SHIFT + T",
          hl.dsp.window.float({ action = "toggle" }))


        -- ==========================================
        -- Workspaces
        -- ==========================================

        for i = 1, 9 do
          hl.bind("SUPER + " .. i,
            hl.dsp.focus({ workspace = i }))

          if i <= 5 then
            hl.bind("SUPER + SHIFT + " .. i,
              hl.dsp.window.move({ workspace = i }))
          end
        end


        -- ==========================================
        -- Layout controls
        -- ==========================================

        -- Toggle grouped/tabbed windows
        hl.bind("SUPER + W",
          hl.dsp.group.toggle())

        -- Maximize window while preserving the panel/work area
        hl.bind("SUPER + F",
          hl.dsp.window.fullscreen({
            mode = "maximized",
            action = "toggle"
          }))

        -- Adjust active window size
        hl.bind("SUPER + MINUS",
          hl.dsp.window.resize({
            x = -100,
            y = 0,
            relative = true
          }))

        hl.bind("SUPER + EQUAL",
          hl.dsp.window.resize({
            x = 100,
            y = 0,
            relative = true
          }))

        -- Actual fullscreen
        hl.bind("SUPER + SHIFT + F",
          hl.dsp.window.fullscreen({
            mode = "fullscreen",
            action = "toggle"
          }))
      '';
  };
}
