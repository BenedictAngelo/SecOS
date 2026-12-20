{
  host,
  variablePath,
  ...
}:
let
  var = import variablePath;
  inherit (var)
    consoleKeyMap
    desktopChoice
    timeZone
    ;
  whatConsoleKeyMap = var.consoleKeyMap or "us";
  currentDesktop =
    if
      builtins.elem desktopChoice [
        "niri"
        "noctalia-niri"
      ]
    then
      "niri"
    else
      "hyprland";
in
{
  nix = {
    settings = {
      download-buffer-size = 200000000;
      auto-optimise-store = true;
      experimental-features = [
        "nix-command"
        "flakes"
      ];
      substituters = [ "https://hyprland.cachix.org" ];
      trusted-public-keys = [ "hyprland.cachix.org-1:a7pgxzMz7+chwVL3/pzj6jIBMioiJM7ypFP8PwtkuGc=" ];
    };
  };
  time.timeZone = timeZone;
  i18n.defaultLocale = "en_US.UTF-8";
  i18n.extraLocaleSettings = {
    LC_ADDRESS = "en_US.UTF-8";
    LC_IDENTIFICATION = "en_US.UTF-8";
    LC_MEASUREMENT = "en_US.UTF-8";
    LC_MONETARY = "en_US.UTF-8";
    LC_NAME = "en_US.UTF-8";
    LC_NUMERIC = "en_US.UTF-8";
    LC_PAPER = "en_US.UTF-8";
    LC_TELEPHONE = "en_US.UTF-8";
    LC_TIME = "en_US.UTF-8";
  };
  environment.variables = {
    NIXOS_OZONE_WL = "1";
    MOZ_ENABLE_WAYLAND = "1";
    ELECTRON_OZONE_PLATFORM_HINT = "wayland";
    XDG_CURRENT_DESKTOP = currentDesktop;
    GTK_USE_PORTAL = "1";
  };
  console.keyMap = whatConsoleKeyMap;
  system.stateVersion = "26.05"; # Do not change!
}
