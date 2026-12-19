{lib, ...}: {
  qt = {
    enable = true;
    platformTheme.name = lib.mkForce "qtct";
  };

  home.sessionVariables.QT_QPA_PLATFORMTHEME = lib.mkForce "qt6ct";
}
