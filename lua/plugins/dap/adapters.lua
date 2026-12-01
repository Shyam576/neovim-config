local dap = require('dap')

-- Go: leoluz/nvim-dap-go wires the delve adapter + sensible launch/test
-- configurations for us (matches gopls being our only Go tooling so far).
require('dap-go').setup()

-- Rust: codelldb, installed via mason-nvim-dap (see plugins/dap/init.lua).
-- Package:get_install_path() was removed from mason.nvim, so the path is
-- built directly, same as the js-debug-adapter path below.
local codelldb_path = vim.fn.stdpath('data') .. '/mason/packages/codelldb/extension/adapter/codelldb'

dap.adapters.codelldb = {
  type = 'server',
  port = '${port}',
  executable = {
    command = codelldb_path,
    args = { '--port', '${port}' },
  },
}

dap.configurations.rust = {
  {
    name = 'Launch',
    type = 'codelldb',
    request = 'launch',
    program = function()
      return vim.fn.input('Path to executable: ', vim.fn.getcwd() .. '/target/debug/', 'file')
    end,
    cwd = '${workspaceFolder}',
    stopOnEntry = false,
  },
}

-- JS/TS: mxsdev/nvim-dap-vscode-js wraps the js-debug-adapter, also
-- installed via mason-nvim-dap.
require('dap-vscode-js').setup({
  debugger_path = vim.fn.stdpath('data') .. '/mason/packages/js-debug-adapter',
  adapters = { 'pwa-node', 'pwa-chrome', 'node-terminal' },
})

for _, language in ipairs({ 'typescript', 'javascript', 'typescriptreact', 'javascriptreact' }) do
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
