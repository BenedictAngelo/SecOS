{variablePath, ...}: let
  inherit (import variablePath) greeterChoice;
in {
  imports = [
    (
      if greeterChoice == "tuigreet"
      then ./tuigreet.nix
      else ./ly.nix
    )
  ];
}
