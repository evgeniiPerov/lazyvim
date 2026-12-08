-- C# / .NET: roslyn.nvim (Microsoft's Roslyn LSP, same server as VS Code C# Dev Kit) instead of
-- LazyVim's lang.dotnet extra (still OmniSharp). Razor/.cshtml via Roslyn co-hosting.
-- Formatting: no format-on-save for C# (no Oriflame repo uses csharpier; whole-file rewrites would
-- pollute team diffs). `<leader>cf` formats through Roslyn, which follows the repo's .editorconfig.
-- Tests: Roslyn "Run Test" / "Debug Test" code lenses → `<leader>cc` on the test line.
return {
  {
    "seblyng/roslyn.nvim",
    ft = { "cs", "razor" },
    opts = {},
    -- init (startup), not config: plugin/roslyn.lua calls vim.lsp.enable() on load, which starts the
    -- client for the already-open buffer before config() would run → settings would be missed.
    init = function()
      -- Roslyn buffers: show Run/Debug Test lenses (LazyVim keeps codelens off by default).
      vim.api.nvim_create_autocmd("LspAttach", {
        group = vim.api.nvim_create_augroup("roslyn_codelens", { clear = true }),
        callback = function(args)
          local client = vim.lsp.get_client_by_id(args.data.client_id)
          if client and client.name == "roslyn" then
            vim.lsp.codelens.enable(true, { bufnr = args.buf })
          end
        end,
      })
      vim.lsp.config("roslyn", {
        settings = {
          ["csharp|code_lens"] = {
            dotnet_enable_tests_code_lens = true,
            dotnet_enable_references_code_lens = false,
          },
          ["csharp|completion"] = {
            dotnet_show_completion_items_from_unimported_namespaces = true,
          },
          ["csharp|inlay_hints"] = {
            dotnet_enable_inlay_hints_for_parameters = true,
            dotnet_enable_inlay_hints_for_literal_parameters = true,
            dotnet_suppress_inlay_hints_for_parameters_that_match_argument_name = true,
            dotnet_suppress_inlay_hints_for_parameters_that_differ_only_by_suffix = true,
          },
          ["csharp|formatting"] = {
            dotnet_organize_imports_on_format = true,
          },
        },
      })
    end,
  },
  {
    "mason-org/mason.nvim",
    opts = { ensure_installed = { "roslyn", "netcoredbg" } },
  },
  {
    "nvim-treesitter/nvim-treesitter",
    opts = { ensure_installed = { "c_sharp", "razor" } },
  },
  {
    "mfussenegger/nvim-dap",
    optional = true,
    opts = function()
      local dap = require("dap")
      -- coreclr = netcoredbg; also used by Roslyn's "Debug Test" lens.
      dap.adapters.coreclr = {
        type = "executable",
        command = vim.fn.stdpath("data") .. "/mason/bin/netcoredbg",
        args = { "--interpreter=vscode" },
      }
      dap.configurations.cs = dap.configurations.cs
        or {
          {
            type = "coreclr",
            name = "Launch .dll",
            request = "launch",
            program = function()
              return vim.fn.input("Path to dll: ", vim.fn.getcwd() .. "/bin/Debug/", "file")
            end,
          },
          {
            type = "coreclr",
            name = "Attach to process",
            request = "attach",
            processId = require("dap.utils").pick_process,
          },
        }
    end,
  },
}
