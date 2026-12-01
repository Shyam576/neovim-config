require('gitsigns').setup({
  signcolumn = true,
  numhl = true,
  word_diff = true,
  current_line_blame = true,
  current_line_blame_opts = {
    delay = 300,
  },
  on_attach = function(bufnr)
    local gitsigns = require('gitsigns')
    local function opts(desc) return { buffer = bufnr, noremap = true, silent = true, desc = desc } end

    -- Hunk navigation
    vim.keymap.set('n', ']c', function() gitsigns.nav_hunk('next') end, opts('Git: next hunk'))
    vim.keymap.set('n', '[c', function() gitsigns.nav_hunk('prev') end, opts('Git: previous hunk'))

    -- Hunk actions
    vim.keymap.set('n', '<leader>hp', gitsigns.preview_hunk, opts('Git: preview hunk'))
    vim.keymap.set('n', '<leader>hs', gitsigns.stage_hunk, opts('Git: stage hunk'))
    vim.keymap.set('n', '<leader>hr', gitsigns.reset_hunk, opts('Git: reset hunk'))
    vim.keymap.set('n', '<leader>hu', gitsigns.undo_stage_hunk, opts('Git: undo stage hunk'))

    -- Buffer-wide actions
    vim.keymap.set('n', '<leader>hb', gitsigns.toggle_current_line_blame, opts('Git: toggle line blame'))
    vim.keymap.set('n', '<leader>hd', gitsigns.diffthis, opts('Git: diff this file'))
  end,
})
