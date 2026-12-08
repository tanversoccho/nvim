-- FILE: after/lsp/pyright.lua
-- PURPOSE: LSP server override
-- NOTE: Merged into this language server's configuration by Neovim.
-- See CUSTOM_RULES_GUIDE.md for the formatting/linting workflow.

-- Python type checking preferences.
-- Change typeCheckingMode to "strict" if desired for a project.
return {
  settings = {
    python = {
      analysis = {
        typeCheckingMode = "basic",
        autoSearchPaths = true,
        useLibraryCodeForTypes = true,
      },
    },
  },
}
