-- FILE: lua/so/linting/config.lua
-- PURPOSE: Edit the list of linters and events without editing linting/init.lua.
-- These are checks/diagnostics only. Linters do not reformat source code.
-- Project-specific rule files (.htmlhintrc, .luacheckrc, ruff.toml)
-- configure how individual external tools interpret your code.
return {
  enabled = true,
  events = { "BufReadPost", "BufWritePost" }, -- No linting on each keystroke.
  debounce_ms = 250,
  linters_by_ft = {
    html = { "htmlhint" },
    lua = { "luacheck" },
    python = { "ruff" },
  },
}
