{ ... }: {
  programs.zsh.initContent = ''
    # Must stay a shell function: it changes this shell's working directory,
    # which a separate script process cannot do.
    y() {
      local tmp cwd yazi_status

      tmp=$(mktemp -t "yazi-cwd.XXXXXX") || return 1

      command yazi "$@" --cwd-file="$tmp"
      yazi_status=$?

      if [[ -r "$tmp" ]]; then
        IFS= read -r cwd < "$tmp"

        if [[ -n "$cwd" && "$cwd" != "$PWD" ]]; then
          builtin cd -- "$cwd"
        fi
      fi

      rm -f -- "$tmp"
      return $yazi_status
    }
  '';
}
