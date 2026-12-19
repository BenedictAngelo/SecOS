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
      PasswordAuthentication = false;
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
}
