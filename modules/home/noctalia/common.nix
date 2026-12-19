{
  inputs,
  wallpaperDir,
  ...
}: {
  imports = [
    inputs.noctalia.homeModules.default
  ];

  programs.noctalia = {
    enable = true;
    systemd.enable = true;

    settings = {
      launch_apps_as_systemd_services = true;

      theme = {
        mode = "auto";
        source = "wallpaper";
        wallpaper_scheme = "m3-tonal-spot";
      };

      wallpaper = {
        enabled = true;
        directory = "${wallpaperDir}";
        default.path = "${wallpaperDir}/nix-wallpaper.png";
      };

      location = {
        auto_locate = true;
        sunset = "20:30";
        sunrise = "07:30";
      };
    };
  };
}
