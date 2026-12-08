-- FILE: after/ftplugin/python.lua
-- PURPOSE: Buffer-local filetype settings
-- NOTE: Editing indentation here does not automatically change an external formatter's syntax rules.
-- See CUSTOM_RULES_GUIDE.md for the formatting/linting workflow.

local opt = vim.opt_local

opt.expandtab = true
opt.shiftwidth = 4
opt.tabstop = 4
opt.softtabstop = 4
opt.textwidth = 88
opt.wrap = false
