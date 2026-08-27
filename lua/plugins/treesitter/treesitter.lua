-- Core treesitter
return {
  'nvim-treesitter/nvim-treesitter',
  lazy = false,
  build = ':TSUpdate',
  config = function()
    vim.o.foldlevel = 99
    vim.o.foldlevelstart = 99

    -- 'jsonc' has no separate parser: it maps to the 'json' parser automatically.
    local parsers =
      { 'bash', 'c', 'css', 'diff', 'go', 'html', 'javascript', 'json', 'lua', 'luadoc', 'markdown', 'markdown_inline', 'python', 'query', 'tsx', 'typescript', 'vim', 'vimdoc', 'yaml' }
    local filetypes = {
      'bash', 'sh', 'c', 'css', 'diff', 'go', 'html', 'javascript', 'javascriptreact', 'json', 'jsonc',
      'lua', 'markdown', 'python', 'query', 'typescript', 'typescriptreact', 'vim', 'help', 'yaml',
    }

    require('nvim-treesitter').install(parsers)

    vim.api.nvim_create_autocmd('FileType', {
      pattern = filetypes,
      callback = function()
        vim.treesitter.start()
        vim.wo[0][0].foldmethod = 'expr'
        vim.wo[0][0].foldexpr = 'v:lua.vim.treesitter.foldexpr()'
        vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
      end,
    })
  end,
}
