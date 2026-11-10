return {
  "lervag/vimtex",
    lazy = false,
  ft = { 'tex', 'plaintex' },
  config = function()
    vim.g.vimtex_view_method = 'zathura_simple'
  end
}
