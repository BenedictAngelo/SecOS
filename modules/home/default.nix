{
  variablePath,
  profile,
  ...
}: let
  vars = import variablePath;

  inherit
    (vars)
    desktopChoice
    vscodeEnable
    terminalChoice
    helixEnable
    virtualEnable
    ;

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
      ./cli
      ./overview
      ./development
      ./emoji
      ./gtk
      ./obs-studio
      ./editors/lazyvim
      ./editors/nano.nix
      ./editors/obsidian.nix
      ./editors/zed.nix
      ./qt
      ./shells
      ./scripts
      ./swappy
      ./tealdeer
      ./terminals/tmux.nix
      ./xdg
      ./yazi
      ./zen-beta
      terminalModule
    ]
    ++ (
      if profile != "vm" && virtualEnable
      then [./virtmanager.nix]
      else []
    )
    ++ desktopModules
    ++ optionalModules;
}
