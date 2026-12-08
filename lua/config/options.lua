require("config.remote_clipboard").setup()
-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here
vim.opt.relativenumber = false

vim.o.scroll = 5 -- for neoscroll

-- Disable LazyVim's autoformat to use our custom autocmd
vim.g.autoformat = false

-- Root = folder nvim was started in. Workspaces (oriflame, cms-craft) are ignore-all meta-repos,
-- so git-root detection climbs out of POCs/scratch into the meta-repo. LSP servers keep their own roots.
vim.g.root_spec = { "cwd" }
