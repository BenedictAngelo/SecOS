{...}: {
  programs.zsh.zsh-abbr = {
    enable = true;

    abbreviations = {
      n = "nvim";
      e = "exit";
      c = "clear";
    };
  };
}
