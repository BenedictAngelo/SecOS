{
  pkgs,
  variablePath,
  ...
}: let
  inherit (import variablePath) thunarEnable;
in {
  programs = {
    thunar = {
      enable = thunarEnable;
      plugins = [
        pkgs.thunar-archive-plugin
        pkgs.thunar-volman
      ];
    };
  };
  environment.systemPackages = with pkgs; [
    ffmpegthumbnailer # Need For Video / Image Preview
  ];
}
