local M = {}

-- For plugins that use setup(opts)
function M.get_opts(name)
  local ok, opts = pcall(require, "plugins.configs." .. name)
  return ok and opts or {}
end

-- For plugins that need executable config
function M.get_config(name)
  local ok, cfg = pcall(require, "plugins.configs." .. name)
  return ok and cfg or function() end
end

return M

