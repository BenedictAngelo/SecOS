{ host, ... }:
let
  vars = import ../../hosts/${host}/variables.nix;

  inherit (vars)
    aiEnable
    ;

in
{
  imports = [
    ./python.nix
    ./rust.nix
    ./web.nix
    ./c.nix
  ]
  ++ (if aiEnable then ./ai.nix else [ ]);
}
