{
  config,
  lib,
  profile,
  variablePath,
  ...
}: let
  inherit (import variablePath) printEnable;
  mkHmActivationEnv = name: _:
    lib.nameValuePair "home-manager-${name}" {
      environment = {
        GIO_USE_VFS = "local";
        GVFS_DISABLE_FUSE = "1";
      };
    };
in {
  imports = [
    (
      if printEnable
      then [./printing.nix]
      else []
    )
  ];
  systemd.services = lib.mapAttrs' mkHmActivationEnv config.home-manager.users;

  services = {
    upower.enable = true;
    libinput.enable = true;
    fstrim.enable = true;
    gvfs.enable = true;
    power-profiles-daemon.enable = true;

    blueman.enable = true;
    tumbler.enable = true;
    gnome.gnome-keyring.enable = true;

    smartd = {
      enable = profile != "vm";
      autodetect = true;
    };

    pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;

      extraConfig.pipewire."92-low-latency" = {
        "context.properties" = {
          "default.clock.rate" = 48000;
          "default.clock.quantum" = 256;
          "default.clock.min-quantum" = 256;
          "default.clock.max-quantum" = 256;
        };
      };

      extraConfig.pipewire-pulse."92-low-latency" = {
        context.modules = [
          {
            name = "libpipewire-module-protocol-pulse";
            args = {
              pulse.min.req = "256/48000";
              pulse.default.req = "256/48000";
              pulse.max.req = "256/48000";
              pulse.min.quantum = "256/48000";
              pulse.max.quantum = "256/48000";
            };
          }
        ];
      };
    };
  };
}
