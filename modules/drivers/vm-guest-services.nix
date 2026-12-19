{
  lib,
  config,
  ...
}:

with lib;

let
  cfg = config.vm.guest-services;
in
{
  options.vm.guest-services = {
    enable = mkEnableOption "Enable Virtual Machine Guest Services";

    spice.enable = mkEnableOption "Enable the stock SPICE guest agent";
  };

  config = mkIf cfg.enable {
    services.qemuGuest.enable = true;
    services.spice-vdagentd.enable = mkDefault cfg.spice.enable;
    services.spice-webdavd.enable = false;
  };
}
