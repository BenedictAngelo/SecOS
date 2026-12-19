{
  pkgs,
  unstable,
  ...
}: {
  home.packages = [
    pkgs.clang
    pkgs.gnumake
    pkgs.cmake
    pkgs.pkg-config
  ];
}
