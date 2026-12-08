-- FILE: lua/so/formatting/rules/html.lua
-- PURPOSE: Source of truth for HTML Beautifier style rules.
-- JS Beautifier supports "indent_inner_html": whether direct children of
-- <head> and <body> receive an extra indentation level.
-- false = your preference; nested tags still indent normally.
-- Docs: https://github.com/beautifier/js-beautify
return {
  indent_inner_html = false,
  preserve_newlines = true,
  max_preserve_newlines = 2,
  wrap_line_length = 0, -- 0 = do not force-wrap attributes/content by line width
  end_with_newline = true,
}
