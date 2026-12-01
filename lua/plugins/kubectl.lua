-- kubectl.nvim: in-buffer Kubernetes navigation. Defaults only -- no automatic
-- context/namespace switching, no automatic mutating actions. Resource
-- deletes/applies/rollout-restarts always require an explicit keypress inside
-- the plugin's own views (see its README for the default mappings).
require('kubectl').setup()

-- Safety: permanently prevent gD/gss/gi from ever being bound to anything,
-- in any view. Every physical kubectl.nvim keymap (globals and per-view) is
-- bound via mappings.map_if_plug_not_set(mode, lhs, plug_target), which
-- first checks vim.fn.hasmapto(plug_target, mode) and skips binding lhs if
-- something already targets that <Plug>. Pointing an inert sentinel mapping
-- at each destructive <Plug> target -- once, now, before any cluster view
-- has ever opened -- makes that check permanently true, so gD/gss/gi are
-- simply never bound, anywhere. This avoids racing kubectl.nvim's own
-- re-application of its defaults when an LSP client attaches to a view
-- buffer (see its mappings.lua apply_mappings/M.setup), which a plain
-- keymap.del right after setup() would lose to.
local disabled_targets = {
  '<Plug>(kubectl.delete)',          -- gD, everywhere
  '<Plug>(kubectl.scale)',           -- gss on Deployments/StatefulSets
  '<Plug>(kubectl.suspend_cronjob)', -- gss on CronJobs
  '<Plug>(kubectl.set_image)',       -- gi, everywhere
}
for i, target in ipairs(disabled_targets) do
  vim.keymap.set('n', ('<Plug>(kubectl-safety-sentinel-%d)'):format(i), target)
end
