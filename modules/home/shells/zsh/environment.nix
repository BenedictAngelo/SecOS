{...}: {
  programs.zsh.initContent = ''
    # Cargo PATH
    typeset -U path
    path=("$HOME/.cargo/bin" $path)
  '';
}
