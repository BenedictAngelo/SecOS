{...}: {
  programs.zsh.initContent = ''
    HISTFILE="$HOME/.zsh_history"
    HISTSIZE=100000
    SAVEHIST=100000

    setopt APPEND_HISTORY
    setopt INC_APPEND_HISTORY
    setopt HIST_IGNORE_DUPS
    setopt HIST_IGNORE_SPACE
    setopt HIST_REDUCE_BLANKS
    setopt SHARE_HISTORY
  '';
}
