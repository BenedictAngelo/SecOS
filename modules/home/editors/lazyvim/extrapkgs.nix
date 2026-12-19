{
  pkgs,
  lazyvim,
  ...
}: {
  programs.lazyvim = {
    extraPackages = with pkgs; [
      # Existing tools
      nixd
      pyright
      tree-sitter
      statix
      lazygit
      nodejs

      # HTML and CSS
      vscode-langservers-extracted

      # Tailwind CSS
      tailwindcss-language-server

      # Docker / Docker Compose
      dockerfile-language-server
      docker-compose-language-service
      hadolint

      # SQL / PostgreSQL
      sqls
      sqlfluff
      postgresql
    ];
  };
}
