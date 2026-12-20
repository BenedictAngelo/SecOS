# Bash-only settings. Shared commands and aliases live in modules/home/scripts.
{ ... }: {
  programs.bash = {
    enable = true;

    shellAliases = {
      n = "nvim";
      e = "exit";
      c = "clear";
    };

    initExtra = ''
      # Fastfetch greeting
      fastfetch

      # Custom prompt
      PS1='╭[\u@\h]:\w\n╰> '

      # PATH (Nix-safe way)
      export PATH="$HOME/.cargo/bin:$PATH"

      # History settings
      HISTSIZE=10000
      HISTFILESIZE=20000
      HISTCONTROL=ignoreboth:erasedups
      shopt -s histappend

      # Better interactive completion
      shopt -s checkwinsize
      shopt -s globstar
    '';

    bashrcExtra = ''
      # Yazi: return to the directory selected inside Yazi
      y() {
        local tmp
        tmp="$(mktemp -t "yazi-cwd.XXXXXX")" || return

        command yazi "$@" --cwd-file="$tmp"
        local exit_code=$?

        if [[ -s "$tmp" ]]; then
          local cwd
          cwd="$(<"$tmp")"
          if [[ -n "$cwd" && "$cwd" != "$PWD" ]]; then
            builtin cd -- "$cwd"
          fi
        fi

        rm -f -- "$tmp"
        return "$exit_code"
      }
    '';
  };

  # Bash programmable completion
  programs.bash.enableCompletion = true;
}
