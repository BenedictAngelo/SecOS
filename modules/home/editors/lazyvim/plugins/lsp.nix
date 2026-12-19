{lazyvim, ...}: {
  programs.lazyvim = {
    plugins = {
      lsp-config = ''
        return {
          {
            "neovim/nvim-lspconfig",
            opts = {
              servers = {
                html = {},
                cssls = {},
                sqls = {},

                tailwindcss = {
                  filetypes_include = { "rust" },

                  settings = {
                    tailwindCSS = {
                      experimental = {
                        classRegex = {
                          'class\\s*=\\s*"([^"]*)"',
                        },
                      },
                    },
                  },
                },
              },
            },
          },
        }
      '';
    };
  };
}
