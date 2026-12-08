-- FILE: init.lua
-- PURPOSE: Neovim startup entry point
-- NOTE: Settings are loaded first, vim.pack/plugins second, and Conform formatting last.
-- See CUSTOM_RULES_GUIDE.md for the formatting/linting workflow.

require("settings")
require("so")

require("so.plugins.conform")
