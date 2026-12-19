{
  pkgs,
  unstable,
  ...
}: {
  home.packages = [
    # ─────────────────────────────────────────────
    # Web / TypeScript
    # ─────────────────────────────────────────────
    pkgs.nodejs
    pkgs.typescript
    pkgs.typescript-language-server

    # Formatting / linting
    pkgs.prettier

    # ─────────────────────────────────────────────
    # CSS
    # ─────────────────────────────────────────────
    pkgs.tailwindcss
    pkgs.sass
  ];
}
