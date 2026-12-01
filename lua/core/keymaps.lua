local map = vim.keymap.set
local function opts(desc) return { noremap = true, silent = true, desc = desc } end

-- Font size presets (laptop vs external monitor): nvim has no font control in
-- terminal mode, so this dispatches per terminal emulator.
--   Terminal.app: AppleScript can set an arbitrary size directly.
--   iTerm2: no API to set an arbitrary size; the only scriptable hook is the
--     SetProfile escape code, which switches to a saved profile. Requires
--     profiles named "Laptop" and "Monitor" (Preferences > Profiles) with the
--     font size you want baked into each one.
--   Ghostty: no scripting/IPC hook exists for this on macOS. Its own
--     Cmd+=/Cmd+-/Cmd+0 shortcuts are built in by default and need no config.
-- Continuous +/- isn't implemented here: Terminal.app, iTerm2 and Ghostty all
-- already bind Cmd+=/Cmd+- natively to that, independent of what's running inside.
local function set_terminal_app_font_size(size)
  size = math.max(9, math.min(30, size))
  vim.fn.system(string.format(
    [[osascript -e 'tell application "Terminal" to set font size of front window to %d']],
    size
  ))
end

local function set_iterm_profile(name)
  io.write(string.format('\027]1337;SetProfile=%s\007', name))
  io.flush()
end

local function set_font_preset(laptop_size, monitor_size, is_laptop)
  local term = vim.env.TERM_PROGRAM
  if term == 'Apple_Terminal' then
    set_terminal_app_font_size(is_laptop and laptop_size or monitor_size)
  elseif term == 'iTerm.app' then
    set_iterm_profile(is_laptop and 'Laptop' or 'Monitor')
  else
    vim.notify(
      (term or 'this terminal') .. ' has no font-size scripting hook; use its built-in Cmd+=/Cmd+-/Cmd+0 shortcuts',
      vim.log.levels.WARN
    )
  end
end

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

-- Font size presets: jump straight to a laptop or external-monitor size
-- (see dispatcher comment above `set_font_preset` for per-terminal caveats)
map('n', '<leader>zl', function() set_font_preset(13, 18, true) end, opts('Font size: laptop preset'))
map('n', '<leader>zm', function() set_font_preset(13, 18, false) end, opts('Font size: monitor preset'))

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

-- Lazygit (floating terminal)
local lazygit_term
map('n', '<leader>gg', function()
  lazygit_term = lazygit_term or require('toggleterm.terminal').Terminal:new({ cmd = 'lazygit', direction = 'float', hidden = true })
  lazygit_term:toggle()
end, opts('Git: open lazygit'))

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

-- Kubernetes (kubectl.nvim) -- :Kubectx / :Kubens remain available as commands
map('n', '<leader>kk', function() require('kubectl').toggle() end, opts('Kubernetes: toggle'))

-- Task runner (overseer.nvim)
map('n', '<leader>or', '<cmd>OverseerRun<CR>', opts('Task: run'))
map('n', '<leader>ot', '<cmd>OverseerToggle<CR>', opts('Task: toggle panel'))
map('n', '<leader>ol', '<cmd>OverseerRestartLast<CR>', opts('Task: restart last'))

