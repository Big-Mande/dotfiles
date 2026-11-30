-- formatting
return {
  "stevearc/conform.nvim",
  event = "BufWritePre",
  cmd = "ConformInfo",
  keys = {
    {
      "<F3>",
      function() require("conform").format({ async = true }) end,
      mode = { "n", "x" },
      desc = "Format buffer",
    },
  },
  opts = {
    formatters_by_ft = {
      lua = { "stylua" },
      c = { "clang_format" },
      cpp = { "clang_format" },
      rust = { "rustfmt" },
      zig = { "zigfmt" },
      python = { "ruff_organize_imports", "ruff_format" },
      sh = { "shfmt" },
      bash = { "shfmt" },
      javascript = { "prettier" },
      typescript = { "prettier" },
      javascriptreact = { "prettier" },
      typescriptreact = { "prettier" },
      json = { "prettier" },
      css = { "prettier" },
      html = { "prettier" },
    },
    default_format_opts = { lsp_format = "fallback" }, -- use the LSP if no formatter is listed
    formatters = {
      shfmt = { prepend_args = { "-i", "4" } },
    },
    -- to format on every save, uncomment:
    -- format_on_save = { timeout_ms = 500 },
  },
}
