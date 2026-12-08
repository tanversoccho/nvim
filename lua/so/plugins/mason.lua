-- FILE: lua/so/plugins/mason.lua
-- PURPOSE: Plugin configuration
-- NOTE: This module configures a plugin already installed via native vim.pack.
-- See CUSTOM_RULES_GUIDE.md for the formatting/linting workflow.

require("mason").setup({
  PATH = "prepend",
  max_concurrent_installers = 2,
})

-- Configure the installer only after Mason. require() caches the module,
-- so the existing plugins/init.lua entry will not configure it twice.
require("so.plugins.mason-tool-installer")
