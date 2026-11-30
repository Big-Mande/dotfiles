-- Language servers.
-- Servers are installed by mason (see plugins/lsp.lua), except rust-analyzer and
-- zls, which should come from your Rust / Zig toolchains so their versions match.
-- Server defaults (cmd, filetypes, root markers) come from nvim-lspconfig.

-- completion capabilities from blink.cmp for every server
vim.lsp.config("*", {
  capabilities = require("blink.cmp").get_lsp_capabilities(),
})

vim.lsp.config("lua_ls", {
  settings = {
    Lua = {
      runtime = { version = "LuaJIT" },
      diagnostics = { globals = { "vim" } },
      workspace = {
        checkThirdParty = false,
        library = { vim.env.VIMRUNTIME },
      },
    },
  },
})

vim.lsp.config("clangd", {
  cmd = { "clangd", "--background-index", "--clang-tidy", "--header-insertion=iwyu" },
})

vim.lsp.config("rust_analyzer", {
  settings = {
    ["rust-analyzer"] = {
      check = { command = "clippy" },
    },
  },
})

vim.lsp.config("basedpyright", {
  settings = {
    basedpyright = {
      -- "standard" is pyright's default; basedpyright's own default ("recommended") is very strict
      analysis = { typeCheckingMode = "standard" },
    },
  },
})

-- installed by mason
vim.lsp.enable({
  "lua_ls",
  "clangd",
  "basedpyright",
  "ruff", -- Python linting; basedpyright handles types/hover
  "bashls", -- uses shellcheck automatically
  "ts_ls",
})

-- toolchain servers: only start them if they are installed
for server, bin in pairs({ rust_analyzer = "rust-analyzer", zls = "zls" }) do
  if vim.fn.executable(bin) == 1 then
    vim.lsp.enable(server)
  end
end

-- keymaps that only exist when a server is attached
vim.api.nvim_create_autocmd("LspAttach", {
  desc = "LSP actions",
  callback = function(event)
    local function map(mode, lhs, rhs, desc)
      vim.keymap.set(mode, lhs, rhs, { buffer = event.buf, desc = desc })
    end

    map("n", "K", vim.lsp.buf.hover, "Hover docs")
    map("n", "gd", vim.lsp.buf.definition, "Go to definition")
    map("n", "gD", vim.lsp.buf.declaration, "Go to declaration")
    map("n", "gi", vim.lsp.buf.implementation, "Go to implementation")
    map("n", "go", vim.lsp.buf.type_definition, "Go to type definition")
    -- references moved off plain `gr` so it doesn't clash with Neovim's
    -- built-in gr* maps (grn, grr, gra, ...) and cause a delay
    map("n", "gR", vim.lsp.buf.references, "List references")
    map("n", "gs", vim.lsp.buf.signature_help, "Signature help")
    map("n", "<leader>rn", vim.lsp.buf.rename, "Rename symbol")
    map("n", "<F4>", vim.lsp.buf.code_action, "Code action")
    -- <F3> (format) lives in plugins/conform.lua

    -- let basedpyright answer hover requests instead of ruff
    local client = vim.lsp.get_client_by_id(event.data.client_id)
    if client and client.name == "ruff" then
      client.server_capabilities.hoverProvider = false
    end
  end,
})
