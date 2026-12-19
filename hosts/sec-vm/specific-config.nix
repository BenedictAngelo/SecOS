{
  ...
}:
{
  services.openssh = {
    enable = true;

    openFirewall = false;

    settings = {
      PermitRootLogin = "no";

      # Require SSH key authentication
      PasswordAuthentication = true;
      KbdInteractiveAuthentication = false;
      PubkeyAuthentication = true;
    };
  };

  services.auto-cpufreq.enable = false;
  services.auto-cpufreq.settings = {
    battery = {
      governor = "powersave";
      turbo = "never";
    };
    charger = {
      governor = "performance";
      turbo = "auto";
    };
  };

  # Enable the spice-vdagentd service for better integration with virtual machines
  services.spice-vdagentd.enable = true;
}
