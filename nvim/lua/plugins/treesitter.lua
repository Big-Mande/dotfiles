-- syntax highlighting / indentation via tree-sitter (nvim-treesitter `main` branch).
-- Needs the `tree-sitter` CLI and a C compiler (install.sh handles both).
local parsers = {
  "bash", "c", "cpp", "rust", "zig", "python", "javascript", "typescript", "tsx",
  "lua", "vim", "vimdoc", "query", "markdown", "markdown_inline",
  "json", "yaml", "toml", "html", "css", "make", "cmake",
}

return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  lazy = false,
  build = ":TSUpdate",
  config = function()
    require("nvim-treesitter").install(parsers)

    vim.api.nvim_create_autocmd("FileType", {
      callback = function(args)
        -- start highlighting if a parser for this filetype is installed
        if pcall(vim.treesitter.start, args.buf) then
          vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end
      end,
    })
  end,
}
