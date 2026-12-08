-- FILE: lua/so/plugins/marks.lua
-- PURPOSE: Plugin configuration
-- NOTE: This module configures a plugin already installed via native vim.pack.
-- See CUSTOM_RULES_GUIDE.md for the formatting/linting workflow.

require("marks").setup({ builtin_marks = {} })
vim.keymap.set(
  "n",
  "<leader>um",
  "<cmd>MarksToggleSigns<CR>",
  { desc = "Toggle mark signs", silent = true }
)
