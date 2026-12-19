{lazyvim, ...}: {
  programs.lazyvim = {
    plugins = {
      snacks-explorer-hidden-files = ''
        return {
          {
            "folke/snacks.nvim",
            opts = {
              explorer = {
                hidden = true,
              },
            },
          },
        }
      '';
      snacks-hidden-files = ''
        return {
          {
            "folke/snacks.nvim",
            opts = {
              picker = {
                hidden = true,
                ignored = true,
              },
            },
          },
        }
      '';
    };
  };
}
