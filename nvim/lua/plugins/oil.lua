-- file explorer: edit a directory like a buffer, then :w to apply changes
return {
  "stevearc/oil.nvim",
  lazy = false, -- needed so it replaces netrw for `nvim .`
  dependencies = { "nvim-tree/nvim-web-devicons" },
  keys = {
    { "<leader>pv", "<cmd>Oil<cr>", desc = "File explorer" },
    { "-", "<cmd>Oil<cr>", desc = "Open parent directory" },
  },
  opts = {
    default_file_explorer = true,
    view_options = { show_hidden = true },
    skip_confirm_for_simple_edits = true,
  },
}
