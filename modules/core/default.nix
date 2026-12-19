{
  inputs,
  host,
  variablePath,
  ...
}:
let
  # Import the host-specific variables.nix
  vars = import variablePath;
in
{
  imports = [
    ./boot.nix
    ./fonts.nix
    ./hardware.nix
    ./network.nix
    ./nfs.nix
    ./nh.nix
    ./quickshell.nix
    ./packages.nix
    ./printing.nix
    ./locks.nix
    ./ly.nix
    ./services.nix
    ./syncthing.nix
    ./system.nix
    ./thunar.nix
    ./user.nix
    ./virtualisation.nix
    ./xserver.nix
    ./cachix.nix
    inputs.stylix.nixosModules.stylix
  ]
  ++ (if vars.isVirtualMachine then [ ./virtual-machine.nix ] else [ ./virtual-host.nix ])
  ++ (if vars.secretsEnable then [ ./secrets.nix ] else [ ])
  ++ (if vars.flatpakEnable then [ ./flatpak.nix ] else [ ])
  ++ (if vars.gamingToolsEnable then [ ./gaming.nix ] else [ ]);
}
