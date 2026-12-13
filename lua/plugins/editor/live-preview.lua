-- Live preview of Markdown (also HTML, AsciiDoc and SVG) in the browser.
-- It updates as you type and follows your scrolling. The server is plain Lua,
-- so it needs no Node.js or build step.
return {
  'brianhuster/live-preview.nvim',
  dependencies = { 'nvim-telescope/telescope.nvim' },
  cmd = { 'LivePreview' },
  keys = {
    {
      '<leader>Mp',
      function()
        -- The plugin has no toggle command, so one key starts or stops it.
        if require('livepreview').is_running() then
          vim.cmd 'LivePreview close'
        else
          vim.cmd 'LivePreview start'
        end
      end,
      ft = 'markdown',
      desc = '[M]arkdown: toggle browser [p]review',
    },
    { '<leader>Mf', '<CMD>LivePreview pick<CR>', desc = '[M]arkdown: pick a [f]ile to preview' },
  },
  config = function()
    require('livepreview.config').set {
      picker = 'telescope',
    }
  end,
}
