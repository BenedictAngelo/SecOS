{variablePath, ...}: let
  inherit
    (import variablePath)
    aiEnable
    ;
in {
  imports =
    [
      ./python.nix
      ./rust.nix
      ./web.nix
      ./c.nix
    ]
    ++ (
      if aiEnable
      then [./ai.nix]
      else []
    );
}
