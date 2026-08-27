-- Python debugging via debugpy
return {
  'mfussenegger/nvim-dap-python',
  ft = 'python',
  dependencies = { 'mfussenegger/nvim-dap' },
  config = function()
    -- Points at the debugpy install managed by Mason (ensure_installed in lspconfig.lua)
    -- rather than a hand-rolled virtualenv.
    local debugpy_path = vim.fn.stdpath 'data' .. '/mason/packages/debugpy/venv/bin/python'
    require('dap-python').setup(debugpy_path)
  end,
  keys = {
    { '<leader>dm', function() require('dap-python').test_method() end, desc = '[D]ebug Test [M]ethod' },
    { '<leader>dC', function() require('dap-python').test_class() end, desc = '[D]ebug Test [C]lass' },
  },
}
