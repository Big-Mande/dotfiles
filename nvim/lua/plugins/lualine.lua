return {
  "nvim-lualine/lualine.nvim",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  event = "VeryLazy",
  opts = {
    options = { theme = "tokyonight" },
    sections = {
      -- 12 hour clock
      lualine_z = { function() return " " .. os.date("%I:%M %p") end },
    },
  },
}
