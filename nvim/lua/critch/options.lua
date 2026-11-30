vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

local opt = vim.opt

-- line numbers
opt.number = true
opt.relativenumber = true
opt.signcolumn = "yes" -- always reserve the gutter so text doesn't shift
opt.cursorline = true

-- indentation: 4 spaces
opt.tabstop = 4
opt.shiftwidth = 4
opt.softtabstop = 4
opt.expandtab = true
opt.smartindent = true

-- search
opt.ignorecase = true
opt.smartcase = true -- case-sensitive only if the search has a capital letter

-- scrolling / layout
opt.scrolloff = 20
opt.wrap = false
opt.splitright = true
opt.splitbelow = true
opt.termguicolors = true

-- share the system clipboard (needs xclip on X11 / wl-clipboard on Wayland)
opt.clipboard = "unnamedplus"

-- persistent undo, no swap files
opt.undofile = true
opt.swapfile = false

opt.updatetime = 250 -- faster gitsigns / diagnostics
opt.timeoutlen = 400 -- how long which-key waits before popping up
opt.mouse = "a"
opt.showmode = false -- lualine already shows the mode

vim.diagnostic.config({
  virtual_text = true,
  severity_sort = true,
  float = { border = "rounded" },
})

-- briefly highlight yanked text
vim.api.nvim_create_autocmd("TextYankPost", {
  callback = function()
    vim.hl.on_yank()
  end,
})
