{
  lib,
  rustPlatform,
  src,
}:

let
  cargoToml = builtins.fromTOML (builtins.readFile (src + "/Cargo.toml"));
in
rustPlatform.buildRustPackage {
  pname = cargoToml.package.name;
  version = cargoToml.package.version;

  inherit src;

  cargoLock.lockFile = src + "/Cargo.lock";

  # Upstream doctor tests rely on systemctl behavior
  # that is not reliable in the Nix build sandbox.
  doCheck = false;

  meta = {
    description = "Standalone Wayland SPICE clipboard bridge";
    homepage = "https://github.com/thelicato/paprika-vdagent";
    license = lib.licenses.gpl3Only;
    platforms = lib.platforms.linux;
    mainProgram = "paprika-vdagent";
  };
}
