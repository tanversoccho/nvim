-- FILE: lua/so/plugins/init.lua
-- PURPOSE: Plugin setup sequence
-- NOTE: Only require plugins after vim.pack.add has made them available.
-- See CUSTOM_RULES_GUIDE.md for the formatting/linting workflow.

-- Explicit order keeps dependencies predictable. New plugin configs must be listed here.
require("so.plugins.treesitter")
require("so.plugins.oil")
require("so.plugins.todo-comments")
require("so.plugins.mini")
require("so.plugins.so-statusline")
require("so.plugins.which-key")
require("so.plugins.marks")
require("so.plugins.gitsigns")
require("so.plugins.indent")
require("so.plugins.telescope")
require("so.plugins.mason")
-- require("so.plugins.mason-lspconfig")
require("so.plugins.nui")
require("so.plugins.lazygit")
require("so.plugins.vim-dadbod")
require("so.plugins.vim-dadbod-ui")
require("so.plugins.nvim-colorizer")
require("so.plugins.nvim-web-devicons")
require("so.plugins.plenary")
require("so.plugins.nvim-lspconfig")
require("so.plugins.mason-tool-installer")

require("so.plugins.dap")

-- nvim-lint is separate from Conform; source formatting stays manual.
-- Only triggers on buffer read/write (not every InsertLeave).
require("so.linting").setup()
