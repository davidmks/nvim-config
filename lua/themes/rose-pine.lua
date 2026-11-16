-- Rose Pine colorscheme
return {
  'rose-pine/neovim',
  name = 'rose-pine',
  lazy = true,
  priority = 1000,
  opts = {
    styles = {
      italic = false,
    },
    highlight_groups = {
      ['@string.documentation'] = { link = 'Comment' },
      ['@string.documentation.python'] = { link = 'Comment' },
    },
  },
}
