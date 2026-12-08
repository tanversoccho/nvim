-- FILE: after/lsp/lua_ls.lua
-- PURPOSE: LSP server override
-- NOTE: Merged into this language server's configuration by Neovim.
-- See CUSTOM_RULES_GUIDE.md for the formatting/linting workflow.

-- Overrides nvim-lspconfig's lua_ls defaults.
return {
  settings = {
    Lua = {
      runtime = { version = "LuaJIT" },
      completion = { callSnippet = "Replace" },
      diagnostics = { globals = { "vim" } },
      workspace = {
        checkThirdParty = false,
        library = {
          vim.env.VIMRUNTIME,
          vim.fn.stdpath("config") .. "/lua",
        },
      },
      telemetry = { enable = false },
    },
  },
}
