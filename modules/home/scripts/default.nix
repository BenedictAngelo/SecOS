# Youre free to add any private scripts to this file with "private" on its name, but please do not commit any secrets to the repository.
{ lib, ... }:

let
  scriptDir = ./.;

  privateScripts = lib.filterAttrs (
    name: type: type == "regular" && lib.hasInfix "private" name && lib.hasSuffix ".nix" name
  ) (builtins.readDir scriptDir);

in
{
  imports = [
    ./shared-scripts.nix
  ]
  ++ map (name: scriptDir + "/${name}") (builtins.attrNames privateScripts);
}
