{variablePath, ...}: let
  inherit (import variablePath) shellChoice;
in {
  imports =
    [
      ./bash
    ]
    ++ (
      if shellChoice == "zsh"
      then [./zsh]
      else [./fish]
    );
}
