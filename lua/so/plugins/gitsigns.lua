-- FILE: lua/so/plugins/gitsigns.lua
-- PURPOSE: Plugin configuration
-- NOTE: This module configures a plugin already installed via native vim.pack.
-- See CUSTOM_RULES_GUIDE.md for the formatting/linting workflow.

require("gitsigns").setup({
  signs = {
    add = { text = "+" },
    change = { text = "~" },
    delete = { text = "_" },
    topdelete = { text = "‾" },
    changedelete = { text = "~" },
  },
}) -- }}}
vim.keymap.set("n", "<leader>ug", ":Gitsigns toggle_signs<CR>", { noremap = true, silent = true })
