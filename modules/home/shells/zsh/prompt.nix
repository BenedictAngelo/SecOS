{ ... }: {
  programs.zsh.initContent = ''
    # Fastfetch greeting
    fastfetch

    # Custom prompt
    PROMPT=$'╭[%n@%m]:%~\n╰> '
  '';
}
