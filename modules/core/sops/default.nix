{host, ...}: {
  sops.age.keyFile = "/var/lib/sops-nix/keys.txt";

  sops.defaultSopsFile = ../../../secrets/${host}.yaml;

  # Add secrets variables here
  sops.secrets.hello = {};
}
