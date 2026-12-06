return {
  "stevearc/conform.nvim",
  event = { "BufWritePre" },
  cmd = { "ConformInfo" },
  keys = {
    {
      "<leader>f",
      function()
        require("conform").format({ lsp_format = "fallback" })
      end,
      mode = { "n", "v" },
      desc = "Format buffer",
    },
  },
  opts = {
    -- Only filetypes listed here are auto-formatted on save; go keeps its
    -- gopls format/organize-imports autocmd in lsp.lua, and bash scripts
    -- use the sh filetype. yaml is intentionally manual (ansible). Other
    -- filetypes can be formatted with <leader>f (falls back to LSP).
    formatters_by_ft = {
      lua = { "stylua" },
      python = { "ruff_format" },
      rust = { "rustfmt", lsp_format = "fallback" },
      sh = { "shfmt" },
      toml = { "taplo" },
    },
    format_on_save = { timeout_ms = 500 },
  },
}
