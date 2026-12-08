-- FILE: after/ftplugin/markdown.lua
-- PURPOSE: Buffer-local filetype settings
-- NOTE: Editing indentation here does not automatically change an external formatter's syntax rules.
-- See CUSTOM_RULES_GUIDE.md for the formatting/linting workflow.

local opt = vim.opt_local

opt.expandtab = true
opt.shiftwidth = 2
opt.tabstop = 2
opt.softtabstop = 2

opt.wrap = true
opt.linebreak = true
opt.breakindent = true
opt.spell = true
opt.spelllang = "en_us"
opt.conceallevel = 2
opt.colorcolumn = ""
