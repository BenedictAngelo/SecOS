{...}: {
  programs.zsh = {
    # ---------------------------------------------
    # Command autosuggestions (Fish-like ghost text)
    # ---------------------------------------------

    autosuggestion = {
      enable = true;
      strategy = [
        "history"
        "completion"
      ];
      highlight = "fg=8";
    };

    # ---------------------------------------------
    # Syntax highlighting
    # ---------------------------------------------

    syntaxHighlighting = {
      enable = true;

      styles = {
        command = "bold";
        path = "underline";
        path_prefix = "underline";
        alias = "fg=cyan,bold";
        builtin = "fg=green";
        function = "fg=green";
        commandseparator = "fg=yellow";
        single-quoted-argument = "fg=yellow";
        double-quoted-argument = "fg=yellow";
        comment = "fg=8";
      };
    };

    # ---------------------------------------------
    # History substring search
    # ---------------------------------------------

    historySubstringSearch = {
      enable = true;
      searchUpKey = ["^[[A"];
      searchDownKey = ["^[[B"];
    };

    # ---------------------------------------------
    # Completion system
    # ---------------------------------------------

    enableCompletion = true;
  };
}
