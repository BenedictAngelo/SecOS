{lazyvim, ...}: {
  programs.lazyvim = {
    config = {
      options = ''
        vim.g.trouble_lualine = false
        vim.opt.relativenumber = false
        vim.opt.wrap = true
        vim.opt.conceallevel = 0
      '';

      keymaps = ''
        vim.keymap.set("n", "<C-s>", "<cmd>w<cr>", { desc = "Save" })
        vim.keymap.set("n", "<leader>qq", "<cmd>qa<cr>", { desc = "Quit all" })
      '';

      autocmds = ''
        vim.api.nvim_create_autocmd("FocusLost", {
          command = "silent! wa",
          desc = "Auto-save on focus loss",
        })
      '';
    };
  };
}
