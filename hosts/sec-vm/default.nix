{ ... }: {
  imports = [
    ./hardware.nix
    ./host-packages.nix
    ./specific-config.nix
  ];
}
