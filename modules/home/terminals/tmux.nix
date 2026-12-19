{
  pkgs,
  host,
  inputs,
  ...
}: let
  vars = import ../../../hosts/${host}/variables.nix;
  inherit (vars) shellChoice;

  shellPackage =
    if shellChoice == "zsh"
    then pkgs.zsh
    else pkgs.fish;
in {
  nixpkgs.overlays = [
    inputs.tmux-which-key.overlays.default
  ];
  imports = [
    inputs.tmux-which-key.homeManagerModules.default
  ];
  programs.tmux = {
    enable = true;
    mouse = true;

    shell = "${shellPackage}/bin/${shellChoice}";
    terminal = "tmux-256color";

    # Keep standard Ctrl+b prefix.
    prefix = "C-b";

    # Vim-style copy mode, not custom pane navigation.
    keyMode = "vi";

    # Start indexing at 1.
    baseIndex = 1;

    clock24 = false;

    plugins = with pkgs.tmuxPlugins; [
      sensible
      resurrect
      continuum
    ];
    tmux-which-key = {
      enable = true;
    };

    extraConfig = ''
      # General settings
      set -ga terminal-overrides ",*:RGB"
      set -g history-limit 50000
      set -g renumber-windows on
      set -g set-clipboard on
      set -g allow-passthrough on

      # Pane indexing
      setw -g pane-base-index 1

      # Keep your TokyoNight Moon appearance
      set -g status on
      set -g status-position top
      set -g status-bg "#222436"
      set -g status-justify left
      set -g status-left-length 100
      set -g status-right-length 100

      # Messages
      set -g message-style "fg=#86e1fc,bg=#3a3f5a,align=centre"
      set -g message-command-style "fg=#86e1fc,bg=#3a3f5a,align=centre"

      # Panes
      set -g pane-border-style "fg=#3a3f5a"
      set -g pane-active-border-style "fg=#82aaff"

      # Windows
      set -g window-status-activity-style "fg=#c8d3f5,bg=#222436,none"
      set -g window-status-separator ""
      set -g window-status-style "fg=#c8d3f5,bg=#222436,none"

      set -g window-status-current-format "#[fg=#82aaff,bg=#222436] #I: #[fg=#c099ff,bg=#222436](✓) #[fg=#86e1fc,bg=#222436]#(echo '#{pane_current_path}' | rev | cut -d'/' -f-2 | rev) "

      set -g window-status-format "#[fg=#82aaff,bg=#222436] #I: #[fg=#c8d3f5,bg=#222436]#W"

      # Statusline
      set -g status-right "#[fg=#82aaff,bg=#222436,nobold,nounderscore,noitalics]#[fg=#222436,bg=#82aaff] #[fg=#c8d3f5,bg=#3a3f5a] #W #[fg=#86e1fc,bg=#3a3f5a]#[fg=#222436,bg=#86e1fc] #[fg=#c8d3f5,bg=#3a3f5a] #S"
      set -g status-left ""

      # Modes
      set -g clock-mode-colour "#82aaff"
      set -g mode-style "fg=#82aaff bg=#444a73 bold"

      # Quality-of-life: preserve current directory in new windows
      bind c new-window -c "#{pane_current_path}"

      # Tmux Resurrect
      set -g @resurrect-capture-pane-contents 'on'

      # Tmux Continuum
      set -g @continuum-restore 'on'
      set -g @continuum-save-interval '15'
    '';
  };
}
