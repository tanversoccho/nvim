-- FILE: after/ftplugin/sql.lua
-- PURPOSE: Buffer-local filetype settings
-- NOTE: Editing indentation here does not automatically change an external formatter's syntax rules.
-- See CUSTOM_RULES_GUIDE.md for the formatting/linting workflow.

local opt = vim.opt_local

-- Disable legacy SQLComplete/dbext integration
vim.bo.omnifunc = ""
vim.bo.completefunc = ""

-- Keep native completion, but exclude SQL omni completion
opt.complete:remove({ "o", "F" })

-- Indentation & formatting
opt.expandtab = true
opt.shiftwidth = 2
opt.tabstop = 2
opt.softtabstop = 2
opt.colorcolumn = "100"

-- SQL abbreviations only in this buffer
local abbrs = {
  -- Queries & clauses
  sf  = "select * from",
  scf = "select count(*) from",
  sd  = "select distinct",
  wh  = "where",
  gb  = "group by",
  ob  = "order by",
  hv  = "having",
  lm  = "limit",

  -- Joins & set operations
  ij  = "inner join",
  lj  = "left join",
  rj  = "right join",
  fj  = "full outer join",
  ua  = "union all",

  -- DML & DDL
  ii  = "insert into",
  up  = "update",
  df  = "delete from",
  ct  = "create table",
  at  = "alter table",
  dt  = "drop table",

  -- Conditions & expressions
  nn  = "is not null",
  isn = "is null",
  bt  = "between",
  cw  = "case when",
}

for lhs, rhs in pairs(abbrs) do
  vim.cmd.inoreabbrev("<buffer> " .. lhs .. " " .. rhs)
end

