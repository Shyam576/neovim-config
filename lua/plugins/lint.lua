require('lint').linters_by_ft = {
  yaml = { 'yamllint' },
  dockerfile = { 'hadolint' },
  sh = { 'shellcheck' },
  bash = { 'shellcheck' },
  zsh = { 'shellcheck' },
}

-- GitHub Actions workflow files stay filetype 'yaml' (so yamlls/SchemaStore
-- keep attaching normally) but lint with actionlint instead of yamllint.
vim.api.nvim_create_autocmd('BufWritePost', {
  callback = function(args)
    local bufnr = args.buf
    if vim.bo[bufnr].filetype == 'yaml'
      and vim.api.nvim_buf_get_name(bufnr):match('%.github/workflows/.+%.ya?ml$') then
      require('lint').try_lint('actionlint')
      return
    end
    require('lint').try_lint()
  end,
})
