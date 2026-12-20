# Fish-only settings. Shared commands and aliases live in modules/home/scripts.
{...}: {
  programs.fish = {
    enable = true;

    shellAbbrs = {
      n = "nvim";
      e = "exit";
      c = "clear";
      # `y` is intentionally NOT an abbreviation: it would expand to plain
      # `yazi` and bypass the function below that follows yazi's directory.
    };

    shellInit = ''
      function fish_greeting
        fastfetch
      end

      function fish_prompt
        set -l dir (string replace -r "^$HOME" "~" -- $PWD)

        printf '╭[%s@%s]:%s\n╰> ' \
          $USER (hostname -s) $dir
      end

    '';

    # Must stay a shell function: it changes this shell's working directory,
    # which a separate script process cannot do.
    functions = {
      y = ''
        set tmp (mktemp -t "yazi-cwd.XXXXXX")
        command yazi $argv --cwd-file="$tmp"

        if read -z cwd <"$tmp"; and test -n "$cwd"; and test "$cwd" != "$PWD"
          builtin cd -- "$cwd"
        end

        rm -f -- "$tmp"
      '';
    };

    interactiveShellInit = ''
      # PATH (Nix-safe way)
      fish_add_path $HOME/.cargo/bin
    '';
  };
}
