{lazyvim, ...}: {
  programs.lazyvim = {
    plugins = {
      colorscheme = ''
        local function script_dir()
          local source = debug.getinfo(1, "S").source
          return source:sub(2):match("^(.*[/\\])") or "./"
        end

        local function NoctaliaThemeExists()
          local f = io.open(script_dir() .. "noctalia.lua", "r")
          if f then
            f:close()
            return true
          end
          return false
        end

        -- If noctalia.lua exists, let it handle the theme
        if NoctaliaThemeExists() then
          return {}
        end

        local function get_noctalia_theme()
          local handle = io.popen("noctalia msg theme-mode-get")
          if not handle then
            return "dark"
          end

          local result = handle:read("*a")
          handle:close()

          result = result:gsub("%s+", "")

          return result == "light" and "light" or "dark"
        end

        -- ============================================
        -- Change this whenever you want another theme
        -- ============================================
        local theme = "tokyonight"
        -- local theme = "gruvbox"

        local background = get_noctalia_theme()

        if theme == "gruvbox" then
          return {
            {
              "ellisonleao/gruvbox.nvim",
              lazy = false,
              priority = 1000,
              config = function()
                vim.o.background = background

                require("gruvbox").setup({})

                vim.cmd.colorscheme("gruvbox")
              end,
            },
          }
        end

        if theme == "tokyonight" then
          return {
            {
              "folke/tokyonight.nvim",
              lazy = false,
              priority = 1000,
              opts = {
                style = background == "light" and "day" or "moon",
              },
              config = function(_, opts)
                require("tokyonight").setup(opts)
                vim.cmd.colorscheme("tokyonight")
              end,
            },
          }
        end

        return {}
      '';
    };
  };
}
