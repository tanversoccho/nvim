-- FILE: after/ftplugin/html.lua
-- PURPOSE: HTML editing defaults (buffer-local).
-- IMPORTANT: These settings control Neovim indentation, NOT HTML beautifier grammar.
-- Actual formatting options are in lua/so/formatting/rules/html.lua.

local opt = vim.opt_local

opt.expandtab = true
opt.shiftwidth = 2
opt.tabstop = 2
opt.softtabstop = 2
opt.wrap = true
opt.linebreak = true
opt.breakindent = true
opt.colorcolumn = "100"

-- HTML indentation while pressing Enter is controlled separately by
-- 'indentexpr'. This feature deliberately DOES NOT replace the built-in
-- HTML indentation engine, because autoindent as-you-type and formatting
-- an existing document are two different tasks.
-- Use :SoFormat to apply the head/body indentation rule to the file.
