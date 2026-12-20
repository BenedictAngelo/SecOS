{variablePath, ...}: let
  inherit (import variablePath) shellChoice;
  shellModule =
    if shellChoice == "zsh"
    then ./zsh
    else ./fish;
in {
  imports =
    [
      ./bash
    ]
    ++ shellModule;
}
