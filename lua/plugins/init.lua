-- bootstrap lazy.nvim then list plugins and configure
local lazypath = vim.fn.stdpath('data')..'/lazy/lazy.nvim'
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({ 'git','clone','--filter=blob:none','https://github.com/folke/lazy.nvim.git','--branch=stable',lazypath })
end
vim.opt.rtp:prepend(lazypath)

require('lazy').setup({
  -- colorscheme
  { 'ellisonleao/gruvbox.nvim', priority = 1000, config = function() vim.cmd('colorscheme gruvbox') end },

  -- file explorer & icons
  { 'nvim-tree/nvim-tree.lua', dependencies = {'nvim-tree/nvim-web-devicons'}, config = function() require('plugins.nvim-tree') end },

  -- telescope
  { 'nvim-telescope/telescope.nvim', dependencies = {'nvim-lua/plenary.nvim'}, config = function() require('plugins.telescope') end },
  { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },

  -- treesitter
  { 'nvim-treesitter/nvim-treesitter', build = ':TSUpdate', config = function() require('plugins.treesitter') end },

  -- LSP + completion
  { 'neovim/nvim-lspconfig' },
  { 'b0o/schemastore.nvim' },
  { 'williamboman/mason.nvim', config = true },
  { 'williamboman/mason-lspconfig.nvim', dependencies = {'williamboman/mason.nvim'} },
  { 'hrsh7th/nvim-cmp', dependencies = {'hrsh7th/cmp-nvim-lsp','L3MON4D3/LuaSnip'}, config = function() require('plugins.lsp.cmp') end },
  { 'hrsh7th/cmp-buffer' }, { 'hrsh7th/cmp-path' }, { 'saadparwaiz1/cmp_luasnip' },

  -- quality of life
  { 'numToStr/Comment.nvim', config = true },
  { 'windwp/nvim-autopairs', config = true },
  { 'kylechui/nvim-surround', config = true },
  { 'lukas-reineke/indent-blankline.nvim', main = 'ibl', config = true },
  { 'stevearc/conform.nvim', config = function() require('plugins.conform') end },
  { 'mfussenegger/nvim-lint', config = function() require('plugins.lint') end },
  { 'akinsho/toggleterm.nvim', config = function() require('plugins.toggleterm') end },
  
  -- navigation
  { 'ThePrimeagen/harpoon', branch = 'harpoon2', dependencies = {'nvim-lua/plenary.nvim'}, config = function() require('plugins.harpoon') end },
  { 'christoomey/vim-tmux-navigator', lazy = false }, -- seamless Ctrl-hjkl across tmux panes and nvim splits

  -- ui
  { 'nvim-lualine/lualine.nvim', config = function() require('plugins.ui') end },
  { 'akinsho/bufferline.nvim', version = '*', dependencies = {'nvim-tree/nvim-web-devicons'}, config = true },
  { 'folke/which-key.nvim', config = true },
  { 'rcarriga/nvim-notify', config = true },

  -- git
  { 'lewis6991/gitsigns.nvim', config = function() require('plugins.git') end },
  { 'tpope/vim-fugitive' },
  { 'famiu/bufdelete.nvim' },
  { 'sindrets/diffview.nvim', dependencies = {'nvim-tree/nvim-web-devicons'}, cmd = {'DiffviewOpen','DiffviewClose','DiffviewFileHistory'}, config = function() require('plugins.diffview') end },

  -- kubernetes & ops tooling
  {
    'ramilito/kubectl.nvim',
    version = '2.*',
    dependencies = 'saghen/blink.lib',
    cmd = { 'Kubectl', 'Kubens', 'Kubectx' },
    config = function() require('plugins.kubectl') end,
  },
  { 'stevearc/overseer.nvim', cmd = { 'OverseerRun', 'OverseerToggle', 'OverseerRestartLast' }, config = function() require('plugins.overseer') end },

  -- diagnostics / lsp ui
  { 'glepnir/lspsaga.nvim', branch = 'main', config = true },
  { 'folke/trouble.nvim', dependencies = {'nvim-tree/nvim-web-devicons'}, config = true },
  { 'folke/todo-comments.nvim', dependencies = {'nvim-lua/plenary.nvim'}, config = function() require('plugins.todo-comments') end },

  -- folding
  { 'kevinhwang91/nvim-ufo', dependencies = {'kevinhwang91/promise-async'}, config = function() require('plugins.ufo') end },

  -- debugging (DAP)
  {
    'mfussenegger/nvim-dap',
    dependencies = {
      'rcarriga/nvim-dap-ui',
      'nvim-neotest/nvim-nio',
      'theHamsta/nvim-dap-virtual-text',
      { 'jay-babu/mason-nvim-dap.nvim', dependencies = { 'williamboman/mason.nvim' } },
      'leoluz/nvim-dap-go',
      'mxsdev/nvim-dap-vscode-js',
    },
    config = function() require('plugins.dap') end,
  },

  -- {'stevearc/aerial.nvim', dependencies = {'nvim-tree/nvim-web-devicons'}, config = function() require('plugins.aerial')end },
  -- {'dstein64/nvim-scrollview', config = true },

  -- sessions and persistence
  { 'folke/persistence.nvim', config = function() require('plugins.persistence') end },

  -- github copilot
  { 'zbirenbaum/copilot.lua', cmd = 'Copilot', event = 'InsertEnter', config = function() require('plugins.copilot') end },
  { 'zbirenbaum/copilot-cmp', dependencies = { 'zbirenbaum/copilot.lua' }, config = true },

  -- markdown rendering
  { 'MeanderingProgrammer/render-markdown.nvim', dependencies = {'nvim-treesitter/nvim-treesitter','nvim-tree/nvim-web-devicons'}, ft = {'markdown'}, config = function() require('plugins.render-markdown') end },

  -- polish / fun
  { 'goolord/alpha-nvim', dependencies = {'nvim-tree/nvim-web-devicons'}, config = function() require('plugins.alpha') end },
  { 'echasnovski/mini.animate', version = false, config = function() require('plugins.mini-animate') end },
  { 'catgoose/nvim-colorizer.lua', event = 'BufReadPre', config = function() require('plugins.colorizer') end },
})

-- load lsp setup
require('plugins.lsp')
