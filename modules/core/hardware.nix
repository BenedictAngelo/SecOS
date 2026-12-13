{ pkgs, ... }: {
  hardware = {
    sane = {
      enable = true;
      extraBackends = [ pkgs.sane-airscan ];
      disabledDefaultBackends = [ "escl" ];
    };
    # Ucomment only if you have a Logitech wireless mouse or keyboard. Otherwise, it will cause issues with the Logitech Unifying Receiver.
    # logitech.wireless.enable = false;
    # logitech.wireless.enableGraphical = false; from 26.05
    graphics.enable = true;
    enableRedistributableFirmware = true;
    keyboard.qmk.enable = true;
    bluetooth.enable = true;
    bluetooth.powerOnBoot = false;
  };
  local.hardware-clock.enable = false;
  # Uncomment if using logitech devices with solaar. This will allow you to manage your Logitech devices from the Solaar GUI.
  # programs.solaar.enable = true;
}
