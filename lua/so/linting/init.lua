-- FILE: lua/so/linting/init.lua
-- PURPOSE: nvim-lint diagnostics. Keep this independent of Conform formatting.
--   :SoLint       -> check current buffer now
--   :SoLintToggle -> enable/disable linting globally for this session
--   vim.b.so_lint_disable = true -> skip one buffer
-- Linters are configured by lua/so/linting/config.lua, with optional
-- project rules such as .htmlhintrc and ruff.toml (see guide).

local M = {}
local config = require("so.linting.config")
local lint = require("lint")
local timers = {}

lint.linters_by_ft = config.linters_by_ft

local function lint_buffer(buf)
  if not vim.api.nvim_buf_is_valid(buf) or not vim.api.nvim_buf_is_loaded(buf) then
    return
  end
  if not config.enabled or vim.b[buf].so_lint_disable then
    return
  end
  if vim.bo[buf].buftype ~= "" then
    return
  end
  local ft = vim.bo[buf].filetype
  if not config.linters_by_ft[ft] then
    return
  end
  -- nvim-lint uses the current buffer internally: run inside its context.
  vim.api.nvim_buf_call(buf, function()
    lint.try_lint()
  end)
end

function M.setup()
  local group = vim.api.nvim_create_augroup("so-nvim-lint", { clear = true })
  vim.api.nvim_create_autocmd(config.events, {
    group = group,
    desc = "Run configured linters after reading or saving a source buffer",
    callback = function(args)
      local buf = args.buf
      -- Debounce repeated read/save events to avoid flooding external processes.
      if timers[buf] then
        timers[buf]:stop()
        timers[buf]:close()
      end
      local timer = vim.uv.new_timer()
      if not timer then return end
      timers[buf] = timer
      timer:start(config.debounce_ms, 0, vim.schedule_wrap(function()
        if timers[buf] == timer then
          timers[buf] = nil
        end
        if not timer:is_closing() then timer:close() end
        lint_buffer(buf)
      end))
    end,
  })
  vim.api.nvim_create_autocmd("BufWipeout", {
    group = group,
    callback = function(args)
      local timer = timers[args.buf]
      if timer then timer:stop(); timer:close(); timers[args.buf] = nil end
    end,
  })
  vim.api.nvim_create_user_command("SoLint", function()
    lint_buffer(vim.api.nvim_get_current_buf())
  end, { desc = "Run the configured linter on this buffer" })
  vim.api.nvim_create_user_command("SoLintToggle", function()
    config.enabled = not config.enabled
    vim.notify("Automatic linting: " .. (config.enabled and "ON" or "OFF"))
  end, { desc = "Toggle linter execution for this Neovim session" })
end

return M
