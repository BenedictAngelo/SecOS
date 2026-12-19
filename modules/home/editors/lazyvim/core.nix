{lazyvim, ...}: {
  programs.lazyvim = {
    enable = true;
    pluginSource = "latest";
  };

  home.sessionVariables = {
    EDITOR = "nvim";
    VISUAL = "nvim";
  };
}
