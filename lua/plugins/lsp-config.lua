return {
  {
    "williamboman/mason.nvim",
    config = function()
      require("mason").setup()
    end,
  },
  -- Mason LSP-Config
  {
    "neovim/nvim-lspconfig",
    keys = {
      { "<leader>ch", "<cmd>LspClangdSwitchSourceHeader<cr>", desc = "Switch Source/Header (C/C++)" },
      { "<leader>si", "<cmd>LspClangdShowSymbolInfo<cr>",     desc = "Show symbol info (C/C++)" },
      { "<leader>rn", "<cmd>lua vim.lsp.buf.rename()<cr>",    desc = "Rename symbol" },
    },
    lazy = false,
    config = function()
      vim.lsp.config('clangd', {
        cmd = {
          "clangd",
          "--background-index",
          "--clang-tidy",
          "--header-insertion=iwyu",
          "--completion-style=detailed",
          "--function-arg-placeholders=0",
          "--query-driver=g++",
          "--fallback-style=llvm",
          "--cross-file-rename",
        }
      })

      vim.lsp.enable('clangd')
      vim.lsp.enable('fortls')
      vim.lsp.enable('lua_ls')
      vim.lsp.enable('bashls')
      vim.lsp.enable('julials')
      vim.lsp.enable('pylsp')

      vim.keymap.set("n", "K", vim.lsp.buf.hover, {})
      vim.keymap.set("n", "gd", vim.lsp.buf.definition, {})
      vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, {})
      vim.keymap.set("n", "<leader>e", vim.diagnostic.open_float, {})
      vim.lsp.config['harper'] = {
    cmd = { 'harper-ls', '--stdio' },
    filetypes = { 'markdown', 'text', 'tex', 'typst' }
}
vim.lsp.enable('harper')
    end,
  },
}
