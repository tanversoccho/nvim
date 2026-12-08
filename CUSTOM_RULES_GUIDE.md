# Neovim configuration guide — formatting, linting and indentation

This ZIP is a commented version of the uploaded `nvim(4).zip`. It keeps **native
`vim.pack`**, **Conform**, and Neovim's **native completion**. It does not add
lazy.nvim or replace your keymaps.

## Start here: the files and their responsibilities

| File | What it controls |
| --- | --- |
| `init.lua` | Starts settings and plugins |
| `lua/so/packages.lua` | Installs Neovim plugins (`vim.pack`) |
| `lua/so/plugins/conform.lua` | Maps filetypes to formatters and defines formatter commands |
| `lua/so/formatting/rules/html.lua` | HTML Beautifier formatting preferences |
| `after/ftplugin/html.lua` | Buffer-local HTML editing indentation, wrapping, color column |
| `lua/so/linting/config.lua` | Which linters run and when |
| `lua/so/linting/init.lua` | Invokes `nvim-lint` and defines `:SoLint` |
| `after/lsp/*.lua` | Language server settings, not external formatter styling |
| `examples/` | Copyable **project-local** linter configs; not applied automatically |

**Three different operations:**

- Typing a newline uses Neovim indent rules / `indentexpr` and `shiftwidth`.
- `:SoFormat` or `<leader>cf` runs the external **Conform** formatter.
- `:SoLint` checks code for errors or style problems; does not rewrite it.

## HTML: keep `<head>` and `<body>` children unindented

Your original config used **Prettier** for HTML. Prettier does not expose
JS Beautifier's `indent_inner_html` option. The updated setup uses **JS
Beautifier for HTML only** and retains Prettier for CSS, JS, TS, JSON, Markdown,
and YAML. JS Beautifier's option `indent_inner_html = false` avoids adding
an extra indentation level *inside* `<head>` and `<body>`; other nested tags
still indent normally. This does **not** prohibit indenting inside `<div>`,
`<section>`, etc.

Windows PowerShell installation:

```powershell
npm install --global js-beautify
Get-Command html-beautify
html-beautify --help
```

If `Get-Command html-beautify` fails, open a new terminal after installing the
npm package and check your npm global bin PATH. On Windows the Conform entry
runs `node` with `js-beautify/js/bin/html-beautify.js` directly to avoid npm's
`.cmd` wrapper problems. If needed, verify `Get-Command node` too.

Edit `lua/so/formatting/rules/html.lua`:

```lua
return {
  indent_inner_html = false, -- true adds one level inside head/body
  preserve_newlines = true,
  max_preserve_newlines = 2,
  wrap_line_length = 0,
  end_with_newline = true,
}
```

The actual indent size is still read from `after/ftplugin/html.lua` via
`vim.bo.shiftwidth`. With `shiftwidth = 2`, nested HTML levels use two spaces.

Example output:

```html
<html>
<head>
<title>My site</title>
</head>
<body>
<main>
  <h1>Hello</h1>
</main>
</body>
</html>
```

Run `:ConformInfo`, `:SoFormat`, or `<leader>cf` inside an HTML file.
If formatting doesn't run, `:ConformInfo` will usually report that
`html-beautify` is unavailable. Do not substitute Prettier for HTML if this
particular indentation rule is essential.

**If you also want Enter in Insert mode to use that exact nesting rule**, that
is a separate `indentexpr`/HTML indent-script configuration; external formatting
on demand does not change Neovim's newline indentation behavior. For now, the
filetype's built-in indent engine remains unchanged deliberately.

## Custom formatter for any other filetype

In `lua/so/plugins/conform.lua`, add or change `formatters_by_ft`:

```lua
formatters_by_ft = {
  lua = { "stylua" },
  html = { "so_html_beautify" },
  -- etc.
}
```

The `formatters` table defines executable commands/args. For tools that
support indentation flags, read the effective buffer options:

```lua
local width = vim.bo[ctx.buf].shiftwidth
if width == 0 then width = vim.bo[ctx.buf].tabstop end
local spaces = vim.bo[ctx.buf].expandtab
```

Then pass the relevant tool-specific options (each CLI uses different names).
`after/ftplugin` is **not** automatically read by a formatter; Conform must
explicitly pass those values, as this config does.

### Formatter configuration precedence

This setup passes options directly to the formatter, so check the formatter's
own documentation for config-file discovery and override order. For instance,
Prettier may also discover project config files; the explicitly passed indent
arguments in your Conform setup take precedence for those options.

## Custom linting rules

The uploaded configuration installed `nvim-lint`, but it contained a reference
to `so.linting.python` without the corresponding module. This updated version
adds one central linting setup. Open `lua/so/linting/config.lua` to change:

```lua
linters_by_ft = {
  html = { "htmlhint" },
  lua = { "luacheck" },
  python = { "ruff" },
}
```

Use Mason to install these executable linters:

```vim
:MasonInstall htmlhint luacheck ruff
```

The global mapping controls **which tool runs**, not the tool's internal rule
set. To customize its rules, copy examples into your **project root**:

- `examples/htmlhint/.htmlhintrc` -> `.htmlhintrc`: enable/disable HTMLHint checks
- `examples/luacheck/.luacheckrc` -> `.luacheckrc`: configure Lua lint warnings
- `examples/ruff/ruff.toml` -> `ruff.toml`: Python Ruff lint preferences

For example, in `.htmlhintrc`, setting `"tagname-lowercase": true` enables a
lowercase tag-name check. Those **lint** rules do not control indentation; HTML
indentation is configured in the Beautifier rules file instead.

Commands: `:SoLint` (manual), `:SoLintToggle` (enable/disable this session).
Read/save events run linters automatically, with a 250ms debounce. **No lint
runs on every InsertEnter/InsertLeave**.

## Verify your setup

```vim
:setlocal filetype? shiftwidth? tabstop? expandtab?
:verbose setlocal indentexpr? formatexpr?
:ConformInfo
:SoFormat
:SoLint
:checkhealth
```

PowerShell tests:

```powershell
nvim --headless "+lua print('Neovim config loaded')" +qa
npm list --global js-beautify --depth=0
```

## Known limitations / important notes

1. Lua comments were added without rewriting most of your existing behavior.
2. JS Beautifier needs a separate npm installation; this ZIP cannot install it
   on your Windows machine.
3. `:SoFormat` is manual only; automatic formatting on save remains disabled.
4. SQL retains your original configuration and dialect behavior.
5. The old `lua/so/formatting/init.lua` is **unused** by this config and kept
   for preservation; do not call it in addition to Conform.
6. Formatter rules cannot enforce every syntax preference: choose a tool that
   actually supports the rule you want.
7. Neovim/Windows runtime behavior must be checked locally; this package was
   statically reviewed and programmatically syntax-checked where possible.
