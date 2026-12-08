-- ponytail: decided once at load from the startup cwd; a later :cd into a real repo keeps it off
-- Start folder git-ignored (POC/scratch inside an ignore-all meta-repo) → every file reads as
-- "ignored" (dimmed + ☑). Git status is noise there, so turn it off; real repos keep it.
local ok, res = pcall(function()
  return vim.system({ "git", "check-ignore", "-q", "." }, { cwd = vim.uv.cwd() }):wait()
end)
local in_ignored_dir = ok and res.code == 0

return {
  "nvim-neo-tree/neo-tree.nvim",
  opts = {
    enable_git_status = not in_ignored_dir,
    filesystem = {
      filtered_items = {
        always_show = { -- remains visible even if other settings would normally hide it
          "Work",
        },
      },
    },
  },
}
