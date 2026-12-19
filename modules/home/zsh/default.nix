{...}: {
  imports = [
    ./aliases.nix
    ./abbreviations.nix
    ./plugins.nix
    ./prompt.nix
    ./history.nix
    ./environment.nix
    ./functions.nix
    ./keybindings.nix
  ];

  programs.zsh = {
    enable = true;
    enableCompletion = true;
  };
}
