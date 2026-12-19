{ pkgs, ... }: {
  environment.systemPackages = with pkgs; [
  ];
  # Add host specific flatpaks here
  services = {
    flatpak = {
      packages = [
      ];
    };
  };

}
