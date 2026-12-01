-- Configure diagnostics display
vim.diagnostic.config({
  virtual_text = {
    prefix = '●',
    source = 'if_many',
  },
  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = "󰅚 ",
      [vim.diagnostic.severity.WARN] = "󰀪 ",
      [vim.diagnostic.severity.HINT] = "󰌶 ",
      [vim.diagnostic.severity.INFO] = " ",
    },
  },
  underline = true,
  update_in_insert = true,
  severity_sort = true,
  float = {
    border = 'rounded',
    source = 'always',
    header = '',
    prefix = '',
  },
})

require('mason').setup()
require('mason-lspconfig').setup()
local capabilities = require('cmp_nvim_lsp').default_capabilities()

-- Enable auto-import capabilities
capabilities.textDocument.completion.completionItem.snippetSupport = true
capabilities.textDocument.completion.completionItem.resolveSupport = {
  properties = { 'documentation', 'detail', 'additionalTextEdits' }
}

local on_attach = function(client, bufnr)
  local function opts(desc) return { buffer = bufnr, desc = desc } end

  -- Navigation
  vim.keymap.set('n','gd',vim.lsp.buf.definition,opts('LSP: go to definition'))
  vim.keymap.set('n','gD',vim.lsp.buf.declaration,opts('LSP: go to declaration'))
  vim.keymap.set('n','gi',vim.lsp.buf.implementation,opts('LSP: go to implementation'))
  vim.keymap.set('n','gr',vim.lsp.buf.references,opts('LSP: find references'))
  vim.keymap.set('n','gt',vim.lsp.buf.type_definition,opts('LSP: go to type definition'))

  -- Documentation & Info
  vim.keymap.set('n','K',vim.lsp.buf.hover,opts('LSP: hover docs'))
  vim.keymap.set('n','<C-k>',vim.lsp.buf.signature_help,opts('LSP: signature help'))

  -- Code Actions & Refactoring
  vim.keymap.set('n','<leader>rn',vim.lsp.buf.rename,opts('LSP: rename symbol'))
  vim.keymap.set('n','<leader>ca',vim.lsp.buf.code_action,opts('LSP: code action'))
  vim.keymap.set('v','<leader>ca',vim.lsp.buf.code_action,opts('LSP: code action'))
  
  -- Auto-import missing imports
  vim.keymap.set('n','<leader>ai',function()
    vim.lsp.buf.code_action({
      apply = true,
      context = {
        only = { 'source.addMissingImports.ts' },
        diagnostics = {},
      },
    })
  end, { buffer = bufnr, desc = 'Add missing imports' })
  
  -- Organize imports
  vim.keymap.set('n','<leader>oi',function()
    vim.lsp.buf.code_action({
      apply = true,
      context = {
        only = { 'source.organizeImports.ts' },
        diagnostics = {},
      },
    })
  end, { buffer = bufnr, desc = 'Organize imports' })
  
  -- Remove unused imports
  vim.keymap.set('n','<leader>ri',function()
    vim.lsp.buf.code_action({
      apply = true,
      context = {
        only = { 'source.removeUnused.ts' },
        diagnostics = {},
      },
    })
  end, { buffer = bufnr, desc = 'Remove unused imports' })
  
  -- Diagnostic navigation
  vim.keymap.set('n','[d',vim.diagnostic.goto_prev,opts('Diagnostics: previous'))
  vim.keymap.set('n',']d',vim.diagnostic.goto_next,opts('Diagnostics: next'))
  vim.keymap.set('n','<leader>d',vim.diagnostic.open_float,opts('Diagnostics: show line'))
  vim.keymap.set('n','<leader>dl',vim.diagnostic.setloclist,opts('Diagnostics: location list'))
  
  -- Enable inlay hints if available (Neovim 0.10+)
  if client.server_capabilities.inlayHintProvider and vim.lsp.inlay_hint then
    vim.lsp.inlay_hint.enable(true, { bufnr = bufnr })
  end
end

require('plugins.lsp.servers').setup({ capabilities = capabilities, on_attach = on_attach })
require('lspsaga').setup({})
