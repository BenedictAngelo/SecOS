{
  pkgs,
  host,
  ...
}: {
  services.openssh = {
    enable = true;

    # Firewall rules are managed by network.nix
    openFirewall = false;

    settings = {
      PermitRootLogin = "no";

      # Require SSH key authentication
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;
      PubkeyAuthentication = true;
    };
  };
}
