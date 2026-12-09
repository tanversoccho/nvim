-- FILE: lua/settings/init.lua
-- PURPOSE: Core editor settings loader
-- NOTE: Options, mappings, autocmds, theme, Netrw and native completion are grouped here.
-- See CUSTOM_RULES_GUIDE.md for the formatting/linting workflow.

require("settings.options")
require("settings.keymaps")
require("settings.autocmds")
require("settings.color")
-- require("settings.netrw")
require("settings.complete").setup()
