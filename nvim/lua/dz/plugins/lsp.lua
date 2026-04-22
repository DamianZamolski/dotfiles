return {
  'neovim/nvim-lspconfig',
  config = function()
    for _, server in ipairs({
      'bashls',
      'cssls',
      'ts_ls',
      'eslint',
      'gopls',
      'lua_ls',
      'openscad_lsp',
      'prismals',
      'svelte',
      'tailwindcss',
    }) do
      vim.lsp.enable(server)
    end
  end,
}
