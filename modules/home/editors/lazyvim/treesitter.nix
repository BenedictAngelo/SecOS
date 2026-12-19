{
  lazyvim,
  pkgs,
  ...
}: {
  programs.lazyvim = {
    treesitterParsers = with pkgs.vimPlugins.nvim-treesitter.grammarPlugins; [
      wgsl # WebGPU Shading Language
      templ # Go templ files
      fish
      bash
      cmake
      rust
      html
      css
      javascript
      typescript
      tsx
      sql
      yaml
      json
      toml
      dockerfile
    ];
  };
}
