{lazyvim, ...}: {
  programs.lazyvim = {
    plugins = {
      codecompanion = ''
        return {
          {
            "olimorris/codecompanion.nvim",
            dependencies = {
              "nvim-lua/plenary.nvim",
            },
            opts = {
              interactions = {
                chat = {
                  adapter = {
                    name = "ollama",
                    model = "qwen3:8b",
                  },
                },
                inline = {
                  adapter = {
                    name = "ollama",
                    model = "qwen3:8b",
                  },
                },
              },
            },
            keys = {
              {
                "<leader>ao",
                "<cmd>CodeCompanionChat<cr>",
                desc = "Ollama Chat",
              },
              {
                "<leader>aI",
                "<cmd>CodeCompanion<cr>",
                mode = { "n", "v" },
                desc = "Ollama Inline",
              },
            },
          },
        }
      '';
      copilot = ''
        return {
          {
            "github/copilot.vim",
            event = "InsertEnter",

            config = function()
              vim.g.copilot_no_tab_map = true

              -- Toggle Copilot inline suggestions for the current buffer.
              vim.keymap.set("n", "<leader>uc", function()
                local enabled = vim.b.copilot_enabled ~= false

                vim.b.copilot_enabled = not enabled

                if vim.b.copilot_enabled then
                  vim.notify("Copilot enabled", vim.log.levels.INFO)
                else
                  vim.notify("Copilot disabled", vim.log.levels.INFO)
                end
              end, {
                desc = "Toggle Copilot inline suggestions",
              })

              vim.keymap.set("i", "<M-l>", 'copilot#Accept("<CR>")', {
                expr = true,
                replace_keycodes = false,
                silent = true,
              })

              vim.keymap.set("i", "<M-]>", "<Plug>(copilot-next)", {
                silent = true,
              })

              vim.keymap.set("i", "<M-[>", "<Plug>(copilot-previous)", {
                silent = true,
              })

              vim.keymap.set("i", "<C-]>", "<Plug>(copilot-dismiss)", {
                silent = true,
              })

              vim.keymap.set("i", "<M-\\>", "<Plug>(copilot-suggest)", {
                silent = true,
              })

              vim.keymap.set("i", "<M-'>", "<Plug>(copilot-accept-word)", {
                silent = true,
              })

              vim.keymap.set("i", "<M-\">", "<Plug>(copilot-accept-line)", {
                silent = true,
              })

              vim.keymap.set("i", "<M-/>", "<Plug>(copilot-dismiss)", {
                silent = true,
              })
            end,
          },
        }
      '';
    };
  };
}
