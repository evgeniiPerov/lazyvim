-- lang.sql extra: keep dadbod (DB client + completion), drop sqlfluff.
-- Oriflame SQL is T-SQL; sqlfluff defaults to ANSI → noise diagnostics, and its format-on-save
-- (our BufWritePre runs conform) would rewrite team .sql files.
local sql_ft = { "sql", "mysql", "plsql" }
return {
  {
    "mfussenegger/nvim-lint",
    opts = function(_, opts)
      for _, ft in ipairs(sql_ft) do
        opts.linters_by_ft[ft] = nil
      end
    end,
  },
  {
    "stevearc/conform.nvim",
    opts = function(_, opts)
      for _, ft in ipairs(sql_ft) do
        opts.formatters_by_ft[ft] = nil
      end
    end,
  },
}
