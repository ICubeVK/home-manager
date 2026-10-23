{ ... }: {
  # Enable Qt theme management
  qt = {
    enable = true;
    platformTheme.name = "qt6ct";
    style.name = "breeze";
  };

  home.sessionVariables = {
    QT_QPA_PLATFORMTHEME = "qt6ct";
  };
}