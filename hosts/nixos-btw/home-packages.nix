{
  pkgs,
  unstable,
  ...
}: {
  home.packages = [
    # Minecraft
    pkgs.jdk25
    pkgs.prismlauncher
    # Medias
    pkgs.spotify
    pkgs.kew
    pkgs.picard
    pkgs.ytmdl
  ];
}
