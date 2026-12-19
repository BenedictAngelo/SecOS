{
  host,
  variablePath,
  ...
}: let
  vars = import variablePath;

  inherit
    (vars)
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
