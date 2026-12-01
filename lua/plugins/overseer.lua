local overseer = require('overseer')
overseer.setup()

-- Restart the most recently finished task (recipe from overseer's own docs:
-- https://github.com/stevearc/overseer.nvim/blob/master/doc/recipes.md#restart-last-task)
vim.api.nvim_create_user_command('OverseerRestartLast', function()
  local task_list = require('overseer.task_list')
  local tasks = overseer.list_tasks({
    status = { overseer.STATUS.SUCCESS, overseer.STATUS.FAILURE, overseer.STATUS.CANCELED },
    sort = task_list.sort_finished_recently,
  })
  if vim.tbl_isempty(tasks) then
    vim.notify('No tasks found', vim.log.levels.WARN)
  else
    overseer.run_action(tasks[1], 'restart')
  end
end, {})

-- Read-only / non-destructive kubectl task templates. None of these apply,
-- delete, or otherwise mutate cluster state.
overseer.register_template({
  name = 'Kubectl: show current context',
  builder = function()
    return { cmd = { 'kubectl', 'config', 'current-context' } }
  end,
})

overseer.register_template({
  name = 'Kubectl: list nodes',
  builder = function()
    return { cmd = { 'kubectl', 'get', 'nodes' } }
  end,
})

overseer.register_template({
  name = 'Kubectl: list pods (all namespaces)',
  builder = function()
    return { cmd = { 'kubectl', 'get', 'pods', '--all-namespaces' } }
  end,
})

-- params as a function so the default re-reads the *current* buffer each
-- time the template is picked, instead of freezing it at plugin-load time.
local function current_file_param(desc)
  return function()
    return {
      file = { type = 'string', default = vim.fn.expand('%:p'), desc = desc },
    }
  end
end

overseer.register_template({
  name = 'Kubeconform: validate current file',
  params = current_file_param('YAML manifest to validate'),
  builder = function(params)
    return { cmd = { 'kubeconform', params.file } }
  end,
})

overseer.register_template({
  name = 'Kubectl: diff current file against cluster',
  params = current_file_param('Manifest to diff'),
  builder = function(params)
    return { cmd = { 'kubectl', 'diff', '-f', params.file } }
  end,
})
