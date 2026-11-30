return {
  -- default server configs (cmd, filetypes, root markers) used by vim.lsp.enable
  { "neovim/nvim-lspconfig", lazy = false },

  -- installs language servers / formatters / linters into ~/.local/share/nvim/mason
  {
    "mason-org/mason.nvim",
    lazy = false, -- must run early so mason's bin dir is on PATH for vim.lsp.enable
    opts = { ui = { border = "rounded" } },
  },

  -- tells mason which tools to install (names are mason package names)
  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    lazy = false,
    dependencies = { "mason-org/mason.nvim" },
    opts = {
      ensure_installed = {
        -- language servers
        "lua-language-server",
        "clangd",
        "basedpyright",
        "ruff", -- python lint + format
        "bash-language-server",
        "typescript-language-server",
        -- formatters / linters
        "stylua",
        "clang-format",
        "shfmt",
        "shellcheck",
        "prettier",
      },
    },
  },
}
