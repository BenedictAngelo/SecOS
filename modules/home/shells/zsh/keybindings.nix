{...}: {
  programs.zsh.initContent = ''
    # Right arrow accepts the complete autosuggestion
    bindkey '^[[C' autosuggest-accept
    bindkey '^[OC' autosuggest-accept

    # History navigation
    bindkey '^[[A' up-line-or-search
    bindkey '^[[B' down-line-or-search
  '';
}
