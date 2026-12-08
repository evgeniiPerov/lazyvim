return {
  "mason-org/mason.nvim",
  opts = {
    -- Crashdummyy registry: `roslyn` package tracks the VS Code C# extension build.
    -- The official registry's `roslyn-language-server` (nuget) lags behind roslyn.nvim's minimum.
    registries = {
      "github:mason-org/mason-registry",
      "github:Crashdummyy/mason-registry",
    },
    ensure_installed = {
      "eslint_d", -- Fast ESLint daemon (used by nvim-eslint)
    },
  },
}
