-- Current kubectl context, cached and refreshed at most every 3s so the
-- statusline doesn't shell out to `kubectl` on every redraw. Colored per
-- context so the active cluster is unmistakable at a glance. Never switches
-- context itself -- purely informational.
local kube_context_colors = {
  ['kubernetes-admin@kubernetes'] = { fg = '#83a598' }, -- GMC-VISA
  ['admin@romtech'] = { fg = '#fabd2f' },                -- RomTech (bare-metal)
  ['romtech-admin-context'] = { fg = '#fb4934' },        -- RomTech GCRO admin
}
local kube_context_cache = { value = '', checked_at = 0 }
local function kube_context()
  local now = vim.loop.now()
  if now - kube_context_cache.checked_at > 3000 then
    kube_context_cache.checked_at = now
    local ctx = vim.fn.system('kubectl config current-context 2>/dev/null')
    kube_context_cache.value = vim.v.shell_error == 0 and vim.trim(ctx) or ''
  end
  return kube_context_cache.value
end

require('lualine').setup({
  options = { theme = 'gruvbox' },
  sections = {
    lualine_a = { 'mode' },
    lualine_b = {
      'branch', 'diff', 'diagnostics',
      {
        function() return kube_context() end,
        icon = '☸',
        color = function() return kube_context_colors[kube_context()] or {} end,
      },
    },
    lualine_c = { 'filename' },
    lualine_x = { 'encoding', 'fileformat', 'filetype' },
    lualine_y = { 'progress' },
    lualine_z = { 'location' },
  },
  -- Lualine only themes the focused window by default; every other split
  -- falls back to bare filename + location with no icons or theme colors
  -- (see lualine/config.lua's built-in inactive_sections). That bare look
  -- is what shows up whenever a resize (or anything else) redraws an
  -- unfocused split -- mirror the useful bits here so it stays legible.
  inactive_sections = {
    lualine_a = {},
    lualine_b = { 'branch', 'diagnostics' },
    lualine_c = { 'filename' },
    lualine_x = { 'filetype' },
    lualine_y = {},
    lualine_z = { 'location' },
  },
})
require('bufferline').setup({ options = { diagnostics = 'nvim_lsp' } })
require('which-key').setup({})
require('nvim-web-devicons').setup({ default = true })
