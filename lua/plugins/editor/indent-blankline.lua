-- Indent guides
return {
  'lukas-reineke/indent-blankline.nvim',
  main = 'ibl',
  event = { 'BufReadPost', 'BufNewFile' },
  ---@module 'ibl'
  ---@type ibl.config
  opts = {
    indent = { char = '¦' },
    scope = { enabled = false },
    exclude = {
      filetypes = {
        'help', 'lazy', 'mason', 'checkhealth', 'lspinfo', 'notify',
        'oil', 'NvimTree', 'gitcommit', 'TelescopePrompt', 'TelescopeResults',
        'markdown_preview', '',
      },
      buftypes = { 'terminal', 'nofile', 'quickfix', 'prompt' },
    },
  },
}
