-- Debug Adapter Protocol (core)
return {
  'mfussenegger/nvim-dap',
  dependencies = {
    { 'rcarriga/nvim-dap-ui', dependencies = { 'nvim-neotest/nvim-nio' } },
    'theHamsta/nvim-dap-virtual-text',
  },
  keys = {
    { '<leader>dc', function() require('dap').continue() end, desc = '[D]ebug [C]ontinue' },
    { '<leader>di', function() require('dap').step_into() end, desc = '[D]ebug Step [I]nto' },
    { '<leader>do', function() require('dap').step_over() end, desc = '[D]ebug Step [O]ver' },
    { '<leader>dO', function() require('dap').step_out() end, desc = '[D]ebug Step [O]ut' },
    { '<leader>db', function() require('dap').toggle_breakpoint() end, desc = '[D]ebug Toggle [B]reakpoint' },
    {
      '<leader>dB',
      function() require('dap').set_breakpoint(vim.fn.input 'Breakpoint condition: ') end,
      desc = '[D]ebug Conditional [B]reakpoint',
    },
    { '<leader>dr', function() require('dap').repl.toggle() end, desc = '[D]ebug Toggle [R]epl' },
    { '<leader>dl', function() require('dap').run_last() end, desc = '[D]ebug Run [L]ast' },
    { '<leader>dt', function() require('dap').terminate() end, desc = '[D]ebug [T]erminate' },
    { '<leader>du', function() require('dapui').toggle() end, desc = '[D]ebug Toggle [U]I' },
  },
  config = function()
    local dap = require 'dap'
    local dapui = require 'dapui'

    dapui.setup()
    require('nvim-dap-virtual-text').setup()

    dap.listeners.after.event_initialized['dapui_config'] = dapui.open
    dap.listeners.before.event_terminated['dapui_config'] = dapui.close
    dap.listeners.before.event_exited['dapui_config'] = dapui.close

    -- JavaScript/TypeScript via vscode-js-debug, installed through Mason as js-debug-adapter.
    -- mason-nvim-dap doesn't ship a handler for it, so the adapter and launch
    -- configs are wired up by hand here.
    local js_debug_path = vim.fn.stdpath 'data' .. '/mason/packages/js-debug-adapter/js-debug/src/dapDebugServer.js'
    dap.adapters['pwa-node'] = {
      type = 'server',
      host = '127.0.0.1',
      port = '${port}',
      executable = {
        command = 'node',
        -- Without an explicit host, dapDebugServer.js binds to the IPv6
        -- loopback (::1) only, which the IPv4 client below can't reach.
        args = { js_debug_path, '${port}', '127.0.0.1' },
      },
    }
    for _, language in ipairs { 'javascript', 'typescript', 'javascriptreact', 'typescriptreact' } do
      dap.configurations[language] = {
        {
          type = 'pwa-node',
          request = 'launch',
          name = 'Launch file',
          program = '${file}',
          cwd = '${workspaceFolder}',
        },
        {
          type = 'pwa-node',
          request = 'attach',
          name = 'Attach to process',
          processId = require('dap.utils').pick_process,
          cwd = '${workspaceFolder}',
        },
      }
    end
  end,
}
