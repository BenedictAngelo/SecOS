{
  inputs,
  host,
  variablePath,
  ...
}: let
  inherit
    (import variablePath)
    virtualEnable
    secretsEnable
    flatpakEnable
    gamingToolsEnable
    ;
in {
  imports =
    [
      ./boot
      ./fonts
      ./hardware
      ./network
      ./nfs
      ./nh
      ./quickshell
      ./packages
      ./authentication
      ./services
      ./syncthing
      ./system
      ./file-manager
      ./user
      ./xserver
      ./cachix
    ]
    ++ (
      if virtualEnable
      then [./virtualization]
      else []
    )
    ++ (
      if secretsEnable
      then [./sops]
      else []
    )
    ++ (
      if flatpakEnable
      then [./flatpak]
      else []
    )
    ++ (
      if gamingToolsEnable
      then [./gaming]
      else []
    );
}
