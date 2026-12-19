{lazyvim, ...}: {
  imports = [
    lazyvim.homeManagerModules.default
    ./core.nix
    ./config.nix
    ./extrapkgs.nix
    ./extras.nix
    ./plugins
    ./treesitter.nix
    ./vim.nix
  ];
}
