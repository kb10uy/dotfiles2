require("kb10uy.plugins").setup();

vim.api.nvim_create_autocmd(
  'VimEnter',
  {
    callback = function()
      local options = require("kb10uy.options");
      local keymaps = require("kb10uy.keymaps");
      options.apply_colorscheme();
      options.apply_options();
      keymaps.apply_keymaps();
      keymaps.register_commands();
    end,
  }
);
