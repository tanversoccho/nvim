-- FILE: lua/so/plugins/oil.lua
-- PURPOSE: Plugin configuration
-- NOTE: This module configures a plugin already installed via native vim.pack.
-- See CUSTOM_RULES_GUIDE.md for the formatting/linting workflow.

require("oil").setup({
  view_options = {
    show_hidden = true,
  },
})

vim.keymap.set("n", "-", "<CMD>Oil<CR>", { desc = "Open parent directory" })
