require('mason-nvim-dap').setup({
  -- names here are nvim-dap adapter names, not raw mason package names
  -- (mason-nvim-dap maps 'js' -> the js-debug-adapter mason package)
  ensure_installed = { 'delve', 'codelldb', 'js' },
  automatic_installation = true,
})

local dap = require('dap')
vim.fn.sign_define('DapBreakpoint', { text = '●', texthl = 'DiagnosticError' })
vim.fn.sign_define('DapBreakpointCondition', { text = '◐', texthl = 'DiagnosticWarn' })
vim.fn.sign_define('DapStopped', { text = '▶', texthl = 'DiagnosticOk', linehl = 'CursorLine' })
vim.fn.sign_define('DapLogPoint', { text = '◆', texthl = 'DiagnosticInfo' })

require('plugins.dap.ui')
require('plugins.dap.adapters')

local map = vim.keymap.set
local function opts(desc) return { noremap = true, silent = true, desc = desc } end

map('n', '<leader>db', dap.toggle_breakpoint, opts('DAP: toggle breakpoint'))
map('n', '<leader>dB', function()
  dap.set_breakpoint(vim.fn.input('Breakpoint condition: '))
end, opts('DAP: conditional breakpoint'))
map('n', '<leader>dc', dap.continue, opts('DAP: continue'))
map('n', '<leader>di', dap.step_into, opts('DAP: step into'))
map('n', '<leader>do', dap.step_over, opts('DAP: step over'))
map('n', '<leader>dO', dap.step_out, opts('DAP: step out'))
map('n', '<leader>dr', dap.repl.toggle, opts('DAP: toggle REPL'))
map('n', '<leader>dl', dap.run_last, opts('DAP: run last'))
map('n', '<leader>dt', dap.terminate, opts('DAP: terminate'))
map('n', '<leader>du', function() require('dapui').toggle() end, opts('DAP UI: toggle'))
