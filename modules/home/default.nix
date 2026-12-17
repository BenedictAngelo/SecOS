{ host, ... }:

let
  vars = import ../../hosts/${host}/variables.nix;

  inherit (vars)
    shellChoice
    barChoice
    vscodeEnable
    terminalChoice
    helixEnable
    geminiEnable
    ;

  # -----------------------------
  # Shell module
  # -----------------------------
  shellModule =
    if shellChoice == "zsh" then ./zsh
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
    if terminalChoice == null then "ghostty"
    else terminalChoice;

  terminalModule =
    if builtins.hasAttr selectedTerminal terminalChoices then
      terminalChoices.${selectedTerminal}
    else
      throw "Unsupported terminalChoice: ${selectedTerminal}";

  # -----------------------------
  # Desktop / WM stack
  # -----------------------------
  desktopModules =
    if barChoice == "noctalia-hyprland" then
      [
        ./hyprland
        ./noctalia/noctalia-hyprland.nix
        ./stylix.nix
        ./rofi
        ./wlogout
        ./swaync.nix
      ]
    else if barChoice == "hyprland" then
      [
        ./hyprland
        ./stylix.nix
        ./rofi
        ./wlogout
        ./swaync.nix
      ]
    else
      [
        ./niri
        ./noctalia/noctalia-niri.nix
      ];

  # -----------------------------
  # Optional features
  # -----------------------------
  optionalModules =
    (if helixEnable then [ ./editors/evil-helix.nix ] else [ ])
    ++ (if vscodeEnable then [ ./editors/vscode.nix ] else [ ])
    ++ (if geminiEnable then [ ./amfora.nix ] else [ ]);
in
{
  imports = [
    ./bash.nix
    ./bashrc-personal.nix
    ./overview.nix
    ./development
    ./cli/bat.nix
    ./cli/btop.nix
    ./cli/cava.nix
    ./emoji.nix
    ./eza.nix
    ./fastfetch
    ./cli/fzf.nix
    ./cli/gh.nix
    ./cli/git.nix
    ./gtk.nix
    ./cli/lazygit.nix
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
    ./virtmanager.nix
    ./xdg.nix
    ./yazi
    ./zen-browser.nix
    ./zoxide.nix

    shellModule
    terminalModule
  ]
  ++ desktopModules
  ++ optionalModules;
}
