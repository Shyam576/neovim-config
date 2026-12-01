local map = vim.keymap.set
local function opts(desc) return { noremap = true, silent = true, desc = desc } end

map('n', '<leader>w', ':w<CR>', opts('Save file'))
map('n', '<leader>q', ':q<CR>', opts('Quit'))
map('n', '<leader>e', ':NvimTreeToggle<CR>', opts('Toggle file explorer'))

-- Window/pane navigation: routed through vim-tmux-navigator so Ctrl-hjkl
-- crosses seamlessly between nvim splits and tmux panes (see ~/.config/tmux/tmux.conf)
map('n', '<C-h>', '<cmd>TmuxNavigateLeft<CR>', opts('Window/pane: move left'))
map('n', '<C-j>', '<cmd>TmuxNavigateDown<CR>', opts('Window/pane: move down'))
map('n', '<C-k>', '<cmd>TmuxNavigateUp<CR>', opts('Window/pane: move up'))
map('n', '<C-l>', '<cmd>TmuxNavigateRight<CR>', opts('Window/pane: move right'))

-- Reduce or increase window size (by 5 columns for faster resizing)
map("n", "<leader>=", "<cmd>vertical resize +5<CR>", opts('Increase window width'))
map("n", "<leader>-", "<cmd>vertical resize -5<CR>", opts('Decrease window width'))
map("n", "<leader>+", "<cmd>horizontal resize +3<CR>", opts('Increase window height'))
map("n", "<leader>_", "<cmd>horizontal resize -3<CR>", opts('Decrease window height'))

map('n', '<leader>h', ':bp<CR>', opts('Previous buffer'))
map('n', '<leader>l', ':bn<CR>', opts('Next buffer'))
map('n', '<leader>bd', ':Bdelete<CR>', opts('Delete buffer'))

-- Clear search highlighting
map('n', '<Esc>', ':nohlsearch<CR>', opts('Clear search highlight'))
map('n', '<leader>nh', ':nohlsearch<CR>', opts('Clear search highlight'))

-- Reload config without restarting Neovim
map('n', '<leader>rc', ':ReloadConfig<CR>', opts('Reload Neovim config'))

-- Diffview: review all uncommitted changes across files
map('n', '<leader>gd', ':DiffviewOpen<CR>', opts('Git: open diff view'))
map('n', '<leader>gc', ':DiffviewClose<CR>', opts('Git: close diff view'))
map('n', '<leader>gh', ':DiffviewFileHistory %<CR>', opts('Git: file history'))

-- Telescope keymaps (lazy-loaded)
map('n', '<leader>ff', function() require('telescope.builtin').find_files() end, opts('Find files'))
map('n', '<leader>fg', function() require('telescope.builtin').live_grep() end, opts('Live grep'))
map('n', '<leader>fb', function() require('telescope.builtin').buffers() end, opts('Find buffers'))

map('n', '<leader>f', function() vim.lsp.buf.format({ async = true }) end, opts('Format buffer'))

-- Harpoon keymaps
map('n', '<leader>a', function() require('harpoon'):list():add() end, opts('Harpoon: add file'))
map('n', '<C-e>', function() require('harpoon').ui:toggle_quick_menu(require('harpoon'):list()) end, opts('Harpoon: toggle menu'))
map('n', '<C-1>', function() require('harpoon'):list():select(1) end, opts('Harpoon: go to file 1'))
map('n', '<C-2>', function() require('harpoon'):list():select(2) end, opts('Harpoon: go to file 2'))
map('n', '<C-3>', function() require('harpoon'):list():select(3) end, opts('Harpoon: go to file 3'))
map('n', '<C-4>', function() require('harpoon'):list():select(4) end, opts('Harpoon: go to file 4'))


--- open and close terminals with specific IDs (won't disappear, just toggle)
map('n', '<leader>t1', '<cmd>1ToggleTerm direction=horizontal<CR>', opts('Terminal 1 (horizontal)'))
map('n', '<leader>t2', '<cmd>2ToggleTerm direction=horizontal<CR>', opts('Terminal 2 (horizontal)'))
map('n', '<leader>t3', '<cmd>3ToggleTerm direction=horizontal<CR>', opts('Terminal 3 (horizontal)'))
map('n', '<leader>tf', '<cmd>ToggleTerm direction=float<CR>', opts('Terminal: floating'))
map('n', '<leader>th', '<cmd>ToggleTerm direction=horizontal<CR>', opts('Terminal: horizontal split'))
map('n', '<leader>tv', '<cmd>ToggleTerm direction=vertical<CR>', opts('Terminal: vertical split'))
map('n', '<C-\\>', '<cmd>ToggleTerm<CR>', opts('Terminal: quick toggle'))
map('t', '<C-\\>', '<cmd>ToggleTerm<CR>', opts('Terminal: quick toggle'))

map('n', '<leader>sv', ':vsplit<CR>', opts('Split window vertically'))
map('n', '<leader>sh', ':split<CR>', opts('Split window horizontally'))
map('n', '<leader>sx', ':close<CR>', opts('Close window'))
map('n', '<leader>se', '<C-w>=', opts('Equalize window sizes'))

-- Session management (persistence.nvim)
map('n', '<leader>sr', function() require('persistence').load() end, opts('Session: restore'))
map('n', '<leader>sl', function() require('persistence').load({ last = true }) end, opts('Session: restore last'))
map('n', '<leader>sc', function() require('persistence').select() end, opts('Session: select'))
map('n', '<leader>sd', function() require('persistence').stop() end, opts('Session: stop saving'))

-- map('n', '<leader>a', '<cmd>AerialToggle<CR>', opts)     -- Toggle outline
-- map('n', '<leader>ao', '<cmd>AerialOpen<CR>', opts)      -- Open outline
-- map('n', '<leader>ac', '<cmd>AerialClose<CR>', opts)     -- Close outline
-- map('n', '<leader>an', '<cmd>AerialNavToggle<CR>', opts) -- Toggle floating nav

-- Trouble (diagnostics/quickfix/loclist list)
map('n', '<leader>xx', '<cmd>Trouble diagnostics toggle<CR>', opts('Diagnostics: toggle'))
map('n', '<leader>xX', '<cmd>Trouble diagnostics toggle filter.buf=0<CR>', opts('Diagnostics: toggle (buffer)'))
map('n', '<leader>xL', '<cmd>Trouble loclist toggle<CR>', opts('Location list: toggle'))
map('n', '<leader>xQ', '<cmd>Trouble qflist toggle<CR>', opts('Quickfix list: toggle'))
map('n', '<leader>cs', '<cmd>Trouble symbols toggle focus=false<CR>', opts('Symbols: toggle'))
map('n', '<leader>cl', '<cmd>Trouble lsp toggle focus=false win.position=right<CR>', opts('LSP: toggle (Trouble)'))

-- Todo comments
map('n', ']t', function() require('todo-comments').jump_next() end, opts('Next TODO comment'))
map('n', '[t', function() require('todo-comments').jump_prev() end, opts('Previous TODO comment'))
map('n', '<leader>st', '<cmd>TodoTelescope<CR>', opts('Search TODOs'))
map('n', '<leader>xt', '<cmd>Trouble todo toggle<CR>', opts('TODOs: toggle (Trouble)'))

-- Folding (nvim-ufo)
map('n', 'zR', function() require('ufo').openAllFolds() end, opts('Open all folds'))
map('n', 'zM', function() require('ufo').closeAllFolds() end, opts('Close all folds'))
map('n', 'zK', function() require('ufo').peekFoldedLinesUnderCursor() end, opts('Peek folded lines'))

