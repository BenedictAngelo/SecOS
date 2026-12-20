{
  variablePath,
  profile,
  ...
}: let
  vars = import variablePath;

  inherit
    (vars)
    shellChoice
    desktopChoice
    vscodeEnable
    terminalChoice
    helixEnable
    ;

  # -----------------------------
  # Shell module
  # -----------------------------
  shellModule =
    if shellChoice == "zsh"
    then ./zsh
    else ./fish;

  # -----------------------------
  # Terminal module
  # -----------------------------
  terminalChoices = {
    kitty = ./terminals/kitty.nix;
    ghostty = ./terminals/ghostty.nix;
    wezterm = ./terminals/wezterm.nix;
    alacritty = ./terminals/alacritty.nix;
    foot = ./terminals/foot.nix;
  };

  selectedTerminal =
    if terminalChoice == null
    then "ghostty"
    else terminalChoice;

  terminalModule =
    if builtins.hasAttr selectedTerminal terminalChoices
    then terminalChoices.${selectedTerminal}
    else throw "Unsupported terminalChoice: ${selectedTerminal}";

  # -----------------------------
  # Desktop / WM stack
  # -----------------------------
  desktopModules =
    if desktopChoice == "noctalia-hyprland"
    then [
      ./hyprland
      ./noctalia/noctalia-hyprland.nix
    ]
    else if desktopChoice == "noctalia-niri"
    then [
      ./niri
      ./noctalia/noctalia-niri.nix
    ]
    else [
      ./niri
      ./noctalia/noctalia-niri.nix
    ];

  # -----------------------------
  # Optional features
  # -----------------------------
  optionalModules =
    (
      if helixEnable
      then [./editors/evil-helix.nix]
      else []
    )
    ++ (
      if vscodeEnable
      then [./editors/vscode.nix]
      else []
    );
in {
  imports =
    [
      ./bash.nix
      ./bashrc-personal.nix
      ./cli
      ./overview.nix
      ./development
      ./emoji.nix
      ./eza.nix
      ./fastfetch
      ./gtk.nix
      ./obs-studio.nix
      ./editors/lazyvim
      ./editors/nano.nix
      ./editors/obsidian.nix
      ./editors/zed.nix
      ./qt.nix
      ./scripts
      ./swappy.nix
      ./tealdeer.nix
      ./terminals/tmux.nix
      ./xdg.nix
      ./yazi
      ./zen-browser.nix
      ./zoxide.nix

      shellModule
      terminalModule
    ]
    ++ (
      if profile == "vm"
      then [./virtmanager.nix]
      else []
    )
    ++ desktopModules
    ++ optionalModules;
}
