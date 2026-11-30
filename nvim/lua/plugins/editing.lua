return {
  -- auto-close brackets and quotes
  { "windwp/nvim-autopairs", event = "InsertEnter", opts = {} },

  -- ys / cs / ds to add, change, delete surrounding pairs
  { "kylechui/nvim-surround", version = "^3.0.0", event = "VeryLazy", opts = {} },
}
