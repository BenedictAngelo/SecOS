{pkgs, ...}: {
  programs.vim = {
    enable = true;
    extraConfig = ''
      set number
      set norelativenumber

      set cursorline
      set signcolumn=yes
      set scrolloff=8
      set sidescrolloff=8

      set expandtab
      set shiftwidth=4
      set tabstop=4
      set softtabstop=4

      set ignorecase
      set smartcase
      set hlsearch
      set incsearch

      set splitbelow
      set splitright

      set mouse=a
      set clipboard+=unnamedplus

      set wrap
      set linebreak
    '';
  };
}
